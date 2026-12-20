<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:output method="text" indent="no"/>

	<xsl:include href="dynamics/Machines.xsl"/>
	<xsl:include href="dynamics/Exciters.xsl"/>
	<xsl:include href="dynamics/Governors.xsl"/>
	<xsl:include href="dynamics/Stabilizers.xsl"/>

	<xsl:template match="cim:SynchronousMachine" mode="individual">
		<xsl:if test="gkh:equipInService(@rdf:ID)">
			<xsl:variable name="smId" select="@rdf:ID"/>
			<xsl:variable name="smRes" select="concat('#', $smId)"/>
			<xsl:variable name="GName" select="gkh:compliantName(concat('GEN_', cim:IdentifiedObject.name))"/>
			<xsl:variable name="ratedSMva" select="gkh:defaultNumbers(if (exists(cim:RotatingMachine.ratedS)) then xs:double(cim:RotatingMachine.ratedS) else (), $base)"/>
			<xsl:variable name="machineBaseVa" select="$ratedSMva * 1000000.0"/>

			<xsl:text>&#10;model </xsl:text>
			<xsl:value-of select="$GName"/>
			<xsl:text>&#10;  extends OpenIPSL.Electrical.Essentials.pfComponent;&#10;  OpenIPSL.Interfaces.PwPin p annotation(Placement(transformation(extent = {{100, -10}, {120, 10}})));&#10;</xsl:text>

			<xsl:variable name="dynTc" select="($DY/rdf:RDF/cim:SynchronousMachineTimeConstantReactance[cim:SynchronousMachineDynamics.SynchronousMachine/@rdf:resource = $smRes])[1]"/>
			<xsl:variable name="dynSimple" select="($DY/rdf:RDF/cim:SynchronousMachineSimplified[cim:SynchronousMachineDynamics.SynchronousMachine/@rdf:resource = $smRes])[1]"/>
			<xsl:variable name="dynUd" select="($DY/rdf:RDF/cim:SynchronousMachineUserDefined[cim:SynchronousMachineDynamics.SynchronousMachine/@rdf:resource = $smRes])[1]"/>

			<xsl:choose>
				<xsl:when test="exists($dynTc)">
					<xsl:apply-templates select="$dynTc">
						<xsl:with-param name="MainName" select="$GName"/>
						<xsl:with-param name="MachineBaseVa" select="$machineBaseVa"/>
					</xsl:apply-templates>
				</xsl:when>
				<xsl:when test="exists($dynSimple)">
					<xsl:apply-templates select="$dynSimple">
						<xsl:with-param name="MainName" select="$GName"/>
						<xsl:with-param name="MachineBaseVa" select="$machineBaseVa"/>
					</xsl:apply-templates>
				</xsl:when>
				<xsl:when test="exists($dynUd)">
					<xsl:apply-templates select="$dynUd">
						<xsl:with-param name="MainName" select="$GName"/>
						<xsl:with-param name="MachineBaseVa" select="$machineBaseVa"/>
					</xsl:apply-templates>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>  // No dynamic machine model in DY profile; using GENCLS fallback&#10;  OpenIPSL.Electrical.Machines.PSSE.GENCLS machine(H = 0.0, D = 0.0, M_b = </xsl:text>
					<xsl:value-of select="gkh:fmt($machineBaseVa, 100000000.0)"/>
					<xsl:text>, V_b = V_b, P_0 = P_0, Q_0 = Q_0, v_0 = v_0, angle_0 = angle_0) annotation(Placement(transformation(extent = {{20, -10}, {40, 10}})));&#10;equation&#10;  connect(machine.p, p);&#10;</xsl:text>
				</xsl:otherwise>
			</xsl:choose>

			<xsl:text>end </xsl:text>
			<xsl:value-of select="$GName"/>
			<xsl:text>;&#10;</xsl:text>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
