<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:template name="EmitLoad">
		<xsl:param name="prefix" as="xs:string"/>
		<xsl:if test="gkh:isFirstWithId(.) and gkh:equipInService(@rdf:ID)">
			<xsl:variable name="loadId" select="@rdf:ID"/>
			<xsl:variable name="cnId" select="gkh:CNfromCE($loadId)"/>
			<xsl:variable name="tmId" select="gkh:TMfromCE($loadId)"/>
			<xsl:variable name="svVolt" select="gkh:CNVoltTree($cnId)"/>
			<xsl:variable name="svLoad" select="gkh:TMLoadTree($tmId)"/>
			<xsl:variable name="sshLoad" select="if (exists($SSH)) then (key('SSH-Load-Index', $loadId, $SSH))[1] else ()"/>
			<xsl:variable name="vlId" select="substring(cim:Equipment.EquipmentContainer/@rdf:resource, 2)"/>
			<xsl:variable name="baseKv" select="gkh:vlBaseVoltage($vlId)"/>
			<xsl:variable name="pMw" select="if (exists($svLoad/cim:SvPowerFlow.p)) then xs:double($svLoad/cim:SvPowerFlow.p) else if (exists($sshLoad/cim:EnergyConsumer.p)) then xs:double($sshLoad/cim:EnergyConsumer.p) else 0.0"/>
			<xsl:variable name="qMvar" select="if (exists($svLoad/cim:SvPowerFlow.q)) then xs:double($svLoad/cim:SvPowerFlow.q) else if (exists($sshLoad/cim:EnergyConsumer.q)) then xs:double($sshLoad/cim:EnergyConsumer.q) else 0.0"/>
			<xsl:variable name="vPu" select="if (exists($svVolt/cim:SvVoltage.v) and $baseKv > 0) then (xs:double($svVolt/cim:SvVoltage.v) div $baseKv) else 1.0"/>
			<xsl:variable name="angRad" select="if (exists($svVolt/cim:SvVoltage.angle)) then (xs:double($svVolt/cim:SvVoltage.angle) * 3.141592653589793 div 180.0) else 0.0"/>
			<xsl:variable name="lrcId" select="substring(cim:EnergyConsumer.LoadResponse/@rdf:resource, 2)"/>
			<xsl:variable name="lrc" select="if (string-length($lrcId) > 0) then (key('Lrc-Index', $lrcId))[1] else ()"/>
			<xsl:text>  OpenIPSL.Electrical.Loads.PSSE.Load </xsl:text>
			<xsl:value-of select="gkh:uniqueName(., gkh:compliantName(concat($prefix, '_', cim:IdentifiedObject.name)))"/>
			<xsl:text>(P_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($pMw * 1000000.0, 0.0)"/>
			<xsl:text>, Q_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($qMvar * 1000000.0, 0.0)"/>
			<xsl:text>, v_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($vPu, 1.0)"/>
			<xsl:text>, angle_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($angRad, 0.0)"/>
			<xsl:if test="exists($lrc)">
				<xsl:text>, a = Complex(</xsl:text>
				<xsl:value-of select="gkh:fmt($lrc/cim:LoadResponseCharacteristic.pConstantCurrent, 0.0)"/>
				<xsl:text>, </xsl:text>
				<xsl:value-of select="gkh:fmt($lrc/cim:LoadResponseCharacteristic.qConstantCurrent, 0.0)"/>
				<xsl:text>), b = Complex(</xsl:text>
				<xsl:value-of select="gkh:fmt($lrc/cim:LoadResponseCharacteristic.pConstantImpedance, 0.0)"/>
				<xsl:text>, </xsl:text>
				<xsl:value-of select="gkh:fmt($lrc/cim:LoadResponseCharacteristic.qConstantImpedance, 0.0)"/>
				<xsl:text>)</xsl:text>
			</xsl:if>
			<xsl:text>, characteristic = 2);&#10;</xsl:text>
		</xsl:if>
	</xsl:template>

	<xsl:template match="cim:ConformLoad">
		<xsl:call-template name="EmitLoad">
			<xsl:with-param name="prefix" select="'CL'"/>
		</xsl:call-template>
	</xsl:template>

	<xsl:template match="cim:NonConformLoad">
		<xsl:call-template name="EmitLoad">
			<xsl:with-param name="prefix" select="'NCL'"/>
		</xsl:call-template>
	</xsl:template>
</xsl:stylesheet>
