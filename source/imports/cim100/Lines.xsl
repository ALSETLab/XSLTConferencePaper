<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:template match="cim:ACLineSegment">
		<xsl:if test="gkh:isFirstWithId(.) and gkh:equipInService(@rdf:ID)">
			<xsl:variable name="baseVoltage" select="gkh:baseVoltage(substring(cim:ConductingEquipment.BaseVoltage/@rdf:resource, 2))"/>
			<xsl:variable name="baseImpedance" select="gkh:baseImpedance($base, $baseVoltage)"/>
			<xsl:variable name="rPu" select="xs:double(cim:ACLineSegment.r) div $baseImpedance"/>
			<xsl:variable name="xPu" select="xs:double(cim:ACLineSegment.x) div $baseImpedance"/>
			<xsl:variable name="gPu" select="if (exists(cim:ACLineSegment.gch)) then (xs:double(cim:ACLineSegment.gch) * $baseImpedance * 0.5) else 0.0"/>
			<xsl:variable name="bPu" select="if (exists(cim:ACLineSegment.bch)) then (xs:double(cim:ACLineSegment.bch) * $baseImpedance * 0.5) else 0.0"/>
			<xsl:text>  OpenIPSL.Electrical.Branches.PwLine </xsl:text>
			<xsl:value-of select="gkh:uniqueName(., gkh:compliantName(concat('L_', cim:IdentifiedObject.name)))"/>
			<xsl:text>(R = </xsl:text>
			<xsl:value-of select="gkh:fmt($rPu, 0.0)"/>
			<xsl:text>, X = </xsl:text>
			<xsl:value-of select="gkh:fmt($xPu, 0.0)"/>
			<xsl:text>, G = </xsl:text>
			<xsl:value-of select="gkh:fmt($gPu, 0.0)"/>
			<xsl:text>, B = </xsl:text>
			<xsl:value-of select="gkh:fmt($bPu, 0.0)"/>
			<xsl:text>);&#10;</xsl:text>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
