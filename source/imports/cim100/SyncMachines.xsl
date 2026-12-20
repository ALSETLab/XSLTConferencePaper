<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:template match="cim:SynchronousMachine" mode="overall">
		<xsl:if test="gkh:isFirstWithId(.) and gkh:equipInService(@rdf:ID)">
			<xsl:variable name="smId" select="@rdf:ID"/>
			<xsl:variable name="gName" select="cim:IdentifiedObject.name"/>
			<xsl:variable name="sName" select="gkh:uniqueName(., gkh:compliantName(concat('gen_', $gName)))"/>
			<xsl:variable name="fName" select="concat('GEN_', substring-after($sName, 'gen_'))"/>
			<xsl:variable name="cnId" select="gkh:CNfromCE($smId)"/>
			<xsl:variable name="tmId" select="gkh:TMfromCE($smId)"/>
			<xsl:variable name="svVolt" select="gkh:CNVoltTree($cnId)"/>
			<xsl:variable name="svLoad" select="gkh:TMLoadTree($tmId)"/>
			<xsl:variable name="sshGen" select="if (exists($SSH)) then (key('SSH-SyncMachine-Index', $smId, $SSH))[1] else ()"/>
			<xsl:variable name="vlId" select="substring(cim:Equipment.EquipmentContainer/@rdf:resource, 2)"/>
			<xsl:variable name="baseKv" select="gkh:vlBaseVoltage($vlId)"/>
			<!-- CGMES uses load sign convention (negative p/q = generation); OpenIPSL uses generator sign convention -->
			<xsl:variable name="pMw" select="if (exists($svLoad/cim:SvPowerFlow.p)) then -xs:double($svLoad/cim:SvPowerFlow.p) else if (exists($sshGen/cim:RotatingMachine.p)) then -xs:double($sshGen/cim:RotatingMachine.p) else 0.0"/>
			<xsl:variable name="qMvar" select="if (exists($svLoad/cim:SvPowerFlow.q)) then -xs:double($svLoad/cim:SvPowerFlow.q) else if (exists($sshGen/cim:RotatingMachine.q)) then -xs:double($sshGen/cim:RotatingMachine.q) else 0.0"/>
			<xsl:variable name="vPu" select="if (exists($svVolt/cim:SvVoltage.v) and $baseKv > 0) then (xs:double($svVolt/cim:SvVoltage.v) div $baseKv) else 1.0"/>
			<xsl:variable name="angRad" select="if (exists($svVolt/cim:SvVoltage.angle)) then (xs:double($svVolt/cim:SvVoltage.angle) * 3.141592653589793 div 180.0) else 0.0"/>
			<xsl:text>  </xsl:text>
			<xsl:value-of select="$SystemName"/>
			<xsl:text>_package.Generators.</xsl:text>
			<xsl:value-of select="$fName"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="$sName"/>
			<xsl:text>(P_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($pMw * 1000000.0, 0.0)"/>
			<xsl:text>, Q_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($qMvar * 1000000.0, 0.0)"/>
			<xsl:text>, V_b = </xsl:text>
			<xsl:value-of select="gkh:fmt($baseKv * 1000.0, 1000.0)"/>
			<xsl:text>, v_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($vPu, 1.0)"/>
			<xsl:text>, angle_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($angRad, 0.0)"/>
			<xsl:text>);&#10;</xsl:text>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
