<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:template match="cim:LinearShuntCompensator">
		<xsl:if test="gkh:isFirstWithId(.) and gkh:equipInService(@rdf:ID)">
			<xsl:variable name="nomU" select="xs:double(cim:ShuntCompensator.nomU)"/>
			<xsl:variable name="baseImpedance" select="gkh:baseImpedance($base, $nomU)"/>
			<xsl:variable name="sections" select="gkh:shuntSections(@rdf:ID, if (exists(cim:ShuntCompensator.normalSections)) then xs:double(cim:ShuntCompensator.normalSections) else 1.0)"/>
			<xsl:variable name="gPu" select="xs:double(cim:LinearShuntCompensator.gPerSection) * $sections * $baseImpedance"/>
			<xsl:variable name="bPu" select="xs:double(cim:LinearShuntCompensator.bPerSection) * $sections * $baseImpedance"/>
			<xsl:text>  OpenIPSL.Electrical.Banks.PSSE.Shunt </xsl:text>
			<xsl:value-of select="gkh:uniqueName(., gkh:compliantName(concat('SH_', cim:IdentifiedObject.name)))"/>
			<xsl:text>(G = </xsl:text>
			<xsl:value-of select="gkh:fmt($gPu, 0.0)"/>
			<xsl:text>, B = </xsl:text>
			<xsl:value-of select="gkh:fmt($bPu, 0.0)"/>
			<xsl:text>);&#10;</xsl:text>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
