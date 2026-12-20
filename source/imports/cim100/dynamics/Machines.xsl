<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<!-- GENCLS (SynchronousMachineSimplified) -->
	<xsl:template match="cim:SynchronousMachineSimplified">
		<xsl:param name="MachineBaseVa" as="xs:double"/>
		<xsl:text>  OpenIPSL.Electrical.Machines.PSSE.GENCLS machine(H = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.inertia, 0.0)"/>
		<xsl:text>, D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.damping, 0.0)"/>
		<xsl:if test="exists(cim:RotatingMachineDynamics.statorResistance)">
			<xsl:text>, R_a = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.statorResistance, 0.0)"/>
		</xsl:if>
		<xsl:text>, M_b = </xsl:text>
		<xsl:value-of select="gkh:fmt($MachineBaseVa, 100000000.0)"/>
		<xsl:text>, V_b = V_b, P_0 = P_0, Q_0 = Q_0, v_0 = v_0, angle_0 = angle_0) annotation(Placement(transformation(extent = {{20, -10}, {40, 10}})));&#10;equation&#10;  connect(machine.p, p);&#10;</xsl:text>
	</xsl:template>

	<!-- User-defined machine fallback -->
	<xsl:template match="cim:SynchronousMachineUserDefined">
		<xsl:param name="MachineBaseVa" as="xs:double"/>
		<xsl:text>  // User-defined machine model: </xsl:text>
		<xsl:value-of select="cim:IdentifiedObject.name"/>
		<xsl:text> (mapped to GENCLS placeholder)&#10;  OpenIPSL.Electrical.Machines.PSSE.GENCLS machine(H = 0.0, D = 0.0, M_b = </xsl:text>
		<xsl:value-of select="gkh:fmt($MachineBaseVa, 100000000.0)"/>
		<xsl:text>, V_b = V_b, P_0 = P_0, Q_0 = Q_0, v_0 = v_0, angle_0 = angle_0) annotation(Placement(transformation(extent = {{20, -10}, {40, 10}})));&#10;equation&#10;  connect(machine.p, p);&#10;</xsl:text>
	</xsl:template>

	<!-- Detailed synchronous machines: GENROU, GENROE, GENSAL, GENSAE, GENTPJ -->
	<xsl:template match="cim:SynchronousMachineTimeConstantReactance">
		<xsl:param name="MachineBaseVa" as="xs:double"/>
		<xsl:variable name="dynId" select="@rdf:ID"/>
		<xsl:variable name="dynRes" select="concat('#', $dynId)"/>
		<xsl:variable name="namePrefix" select="upper-case(gkh:modelName(cim:IdentifiedObject.name))"/>
		<xsl:variable name="GenType" as="xs:string">
			<xsl:choose>
				<xsl:when test="$namePrefix = ('GENROU', 'GENROE', 'GENSAL', 'GENSAE', 'GENTPJ')">
					<xsl:sequence select="$namePrefix"/>
				</xsl:when>
				<xsl:when test="ends-with(cim:SynchronousMachineTimeConstantReactance.modelType/@rdf:resource, 'subtransientTypeJ')">
					<xsl:sequence select="'GENTPJ'"/>
				</xsl:when>
				<xsl:when test="ends-with(cim:SynchronousMachineTimeConstantReactance.rotorType/@rdf:resource, 'salientPole')">
					<xsl:sequence select="'GENSAL'"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:sequence select="'GENROU'"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>

		<xsl:variable name="statorR" select="if (exists(cim:RotatingMachineDynamics.statorResistance)) then cim:RotatingMachineDynamics.statorResistance else cim:SynchronousMachineTimeConstantReactance.statorResistance"/>
		<xsl:variable name="xQuadSub" select="if (exists(cim:SynchronousMachineTimeConstantReactance.xQuadSubtrans)) then cim:SynchronousMachineTimeConstantReactance.xQuadSubtrans else cim:SynchronousMachineTimeConstantReactance.xDirectSubtrans"/>

		<xsl:text>  OpenIPSL.Electrical.Machines.PSSE.</xsl:text>
		<xsl:value-of select="$GenType"/>
		<xsl:text> machine(Tpd0 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.tpdo, 0.0)"/>
		<xsl:text>, Tppd0 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.tppdo, 0.0)"/>
		<xsl:if test="$GenType = ('GENROU', 'GENROE', 'GENTPJ')">
			<xsl:text>, Tpq0 = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.tpqo, 0.0)"/>
		</xsl:if>
		<xsl:text>, Tppq0 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.tppqo, 0.0)"/>
		<xsl:text>, H = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.inertia, 0.0)"/>
		<xsl:text>, D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.damping, 0.0)"/>
		<xsl:text>, Xd = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.xDirectSync, 0.0)"/>
		<xsl:text>, Xq = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.xQuadSync, 0.0)"/>
		<xsl:text>, Xpd = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.xDirectTrans, 0.0)"/>
		<xsl:if test="$GenType = ('GENROU', 'GENROE', 'GENTPJ')">
			<xsl:text>, Xpq = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.xQuadTrans, 0.0)"/>
		</xsl:if>
		<xsl:text>, Xppd = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.xDirectSubtrans, 0.0)"/>
		<xsl:text>, Xppq = </xsl:text>
		<xsl:value-of select="gkh:fmt($xQuadSub, 0.0)"/>
		<xsl:text>, Xl = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.statorLeakageReactance, 0.0)"/>
		<xsl:text>, S10 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.saturationFactor, 0.0)"/>
		<xsl:text>, S12 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:RotatingMachineDynamics.saturationFactor120, 0.0)"/>
		<xsl:if test="$GenType = 'GENTPJ'">
			<xsl:text>, Kis = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:SynchronousMachineTimeConstantReactance.ks, 0.0)"/>
		</xsl:if>
		<xsl:text>, R_a = </xsl:text>
		<xsl:value-of select="gkh:fmt($statorR, 0.0)"/>
		<xsl:text>, M_b = </xsl:text>
		<xsl:value-of select="gkh:fmt($MachineBaseVa, 100000000.0)"/>
		<xsl:text>, V_b = V_b, P_0 = P_0, Q_0 = Q_0, v_0 = v_0, angle_0 = angle_0) annotation(Placement(transformation(extent = {{20, -10}, {40, 10}})));&#10;</xsl:text>

		<!-- Locate attached Governor, Exciter, and Stabilizer (context node is already in the DY document) -->
		<xsl:variable name="gov" select="(key('DY-GovByMach-Index', $dynRes))[1]"/>
		<xsl:variable name="exc" select="(key('DY-ExcByMach-Index', $dynRes))[1]"/>
		<xsl:variable name="pss" select="if (exists($exc)) then (key('DY-PssByExc-Index', concat('#', $exc/@rdf:ID)))[1] else ()"/>

		<!-- Emit Governor -->
		<xsl:variable name="govModelName" as="xs:string">
			<xsl:choose>
				<xsl:when test="exists($gov)">
					<xsl:sequence select="upper-case(gkh:modelName($gov/cim:IdentifiedObject.name))"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:sequence select="'CONSTANTPOWER'"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:choose>
			<xsl:when test="exists($gov)">
				<xsl:apply-templates select="$gov"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>  // No turbine-governor&#10;  OpenIPSL.Electrical.Controls.PSSE.TG.ConstantPower governor annotation(Placement(transformation(extent = {{-30, 20}, {-10, 40}})));&#10;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>

		<!-- Emit Exciter -->
		<xsl:choose>
			<xsl:when test="exists($exc)">
				<xsl:apply-templates select="$exc"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>  // No exciter&#10;  OpenIPSL.Electrical.Controls.PSSE.ES.ConstantExcitation exciter annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>

		<!-- Emit Stabilizer -->
		<xsl:variable name="pssModelName" as="xs:string">
			<xsl:choose>
				<xsl:when test="exists($pss)">
					<xsl:sequence select="upper-case(gkh:modelName($pss/cim:IdentifiedObject.name))"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:sequence select="'DISABLEDPSS'"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:choose>
			<xsl:when test="exists($pss)">
				<xsl:apply-templates select="$pss"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.PSS.DisabledPSS stabilizer annotation(Placement(transformation(extent = {{-70, -10}, {-50, 10}})));&#10;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>

		<xsl:text>  Modelica.Blocks.Sources.Constant zero(k = 0) annotation(Placement(transformation(extent = {{-10, -10}, {10, 10}}, origin = {-10, -52}, rotation = -270)));&#10;&#10;equation&#10;</xsl:text>
		<xsl:text>  connect(machine.p, p);&#10;</xsl:text>

		<!-- Exciter connections -->
		<xsl:text>  connect(stabilizer.VOTHSG, exciter.VOTHSG);&#10;</xsl:text>
		<xsl:text>  connect(machine.XADIFD, exciter.XADIFD);&#10;</xsl:text>
		<xsl:text>  connect(machine.EFD0, exciter.EFD0);&#10;</xsl:text>
		<xsl:text>  connect(machine.ETERM, exciter.ECOMP);&#10;</xsl:text>
		<xsl:text>  connect(machine.EFD, exciter.EFD);&#10;</xsl:text>
		<xsl:text>  connect(zero.y, exciter.VUEL);&#10;</xsl:text>
		<xsl:text>  connect(zero.y, exciter.VOEL);&#10;</xsl:text>
		<xsl:choose>
			<xsl:when test="exists($exc) and local-name($exc) = 'ExcIEEEST1A'">
				<xsl:text>  connect(machine.ETERM, exciter.VT);&#10;</xsl:text>
				<xsl:text>  connect(zero.y, exciter.VOTHSG2);&#10;</xsl:text>
				<xsl:text>  connect(zero.y, exciter.VUEL2);&#10;</xsl:text>
				<xsl:text>  connect(zero.y, exciter.VUEL3);&#10;</xsl:text>
			</xsl:when>
			<xsl:when test="exists($exc) and local-name($exc) = ('ExcIEEEAC7B', 'ExcIEEEDC2A', 'ExcIEEEDC4B')">
				<xsl:text>  connect(machine.ETERM, exciter.VT);&#10;</xsl:text>
			</xsl:when>
		</xsl:choose>

		<!-- Stabilizer input connections tailored to OpenIPSL v3.1.0 connectors -->
		<xsl:choose>
			<xsl:when test="$pssModelName = ('STAB2A', 'STAB3')">
				<xsl:text>  connect(machine.PELEC, stabilizer.PELEC);&#10;</xsl:text>
			</xsl:when>
			<xsl:when test="$pssModelName = 'IEEEST'">
				<xsl:text>  connect(machine.SPEED, stabilizer.V_S);&#10;</xsl:text>
				<xsl:text>  connect(machine.ETERM, stabilizer.V_CT);&#10;</xsl:text>
			</xsl:when>
			<xsl:when test="$pssModelName = 'IEE2ST'">
				<xsl:text>  connect(machine.SPEED, stabilizer.V_S1);&#10;</xsl:text>
				<xsl:text>  connect(machine.PELEC, stabilizer.V_S2);&#10;</xsl:text>
				<xsl:text>  connect(machine.ETERM, stabilizer.VCT);&#10;</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>  connect(machine.SPEED, stabilizer.V_S1);&#10;</xsl:text>
				<xsl:text>  connect(machine.PELEC, stabilizer.V_S2);&#10;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>

		<!-- Governor connections tailored to OpenIPSL v3.1.0 connectors -->
		<xsl:choose>
			<xsl:when test="$govModelName = ('GGOV1', 'GGOV1DU', 'WPIDHY')">
				<xsl:text>  connect(governor.PMECH, machine.PMECH);&#10;</xsl:text>
				<xsl:text>  connect(machine.SPEED, governor.SPEED);&#10;</xsl:text>
				<xsl:text>  connect(machine.PELEC, governor.PELEC);&#10;</xsl:text>
			</xsl:when>
			<xsl:when test="$govModelName = 'WEHGOV'">
				<xsl:text>  connect(governor.PMECH, machine.PMECH);&#10;</xsl:text>
				<xsl:text>  connect(machine.SPEED, governor.SPEED);&#10;</xsl:text>
				<xsl:text>  connect(machine.PELEC, governor.PELEC);&#10;</xsl:text>
				<xsl:text>  connect(machine.PMECH0, governor.PMECH0);&#10;</xsl:text>
			</xsl:when>
			<xsl:when test="$govModelName = 'IEEEG1'">
				<xsl:text>  connect(governor.PMECH_HP, machine.PMECH);&#10;</xsl:text>
				<xsl:text>  connect(machine.SPEED, governor.SPEED_HP);&#10;</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>  connect(governor.PMECH, machine.PMECH);&#10;</xsl:text>
				<xsl:text>  connect(machine.SPEED, governor.SPEED);&#10;</xsl:text>
				<xsl:text>  connect(machine.PMECH0, governor.PMECH0);&#10;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
