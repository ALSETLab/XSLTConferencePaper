<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:template match="cim:ConnectivityNode">
		<xsl:if test="gkh:isFirstWithId(.)">
			<xsl:variable name="svVolt" select="gkh:CNVoltTree(@rdf:ID)"/>
			<xsl:variable name="vlId" select="substring(cim:ConnectivityNode.ConnectivityNodeContainer/@rdf:resource, 2)"/>
			<xsl:variable name="baseKv" select="gkh:vlBaseVoltage($vlId)"/>
			<xsl:variable name="vPu" select="if (exists($svVolt/cim:SvVoltage.v) and $baseKv > 0) then (xs:double($svVolt/cim:SvVoltage.v) div $baseKv) else 1.0"/>
			<xsl:variable name="angRad" select="if (exists($svVolt/cim:SvVoltage.angle)) then (xs:double($svVolt/cim:SvVoltage.angle) * 3.141592653589793 div 180.0) else 0.0"/>
			<xsl:text>  OpenIPSL.Electrical.Buses.Bus </xsl:text>
			<xsl:value-of select="gkh:uniqueName(., gkh:compliantName(cim:IdentifiedObject.name))"/>
			<xsl:text>(V_b = </xsl:text>
			<xsl:value-of select="gkh:fmt($baseKv * 1000.0, 1000.0)"/>
			<xsl:text>, v_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($vPu, 1.0)"/>
			<xsl:text>, angle_0 = </xsl:text>
			<xsl:value-of select="gkh:fmt($angRad, 0.0)"/>
			<xsl:text>);&#10;</xsl:text>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
