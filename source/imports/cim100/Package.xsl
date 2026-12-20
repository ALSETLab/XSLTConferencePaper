<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:md="http://iec.ch/TC57/61970-552/ModelDescription/1#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh md rdf">

	<xsl:output method="text" indent="no"/>

	<xsl:template match="md:FullModel">
		<xsl:value-of select="$SystemName"/>
		<xsl:text>_package "System automatically translated from CGMES 3.0 (CIM100) using XSLT_OpenIPSL."&#10;model </xsl:text>
		<xsl:value-of select="$SystemName"/>
		<xsl:text>&#10;  inner OpenIPSL.Electrical.SystemBase SysData(S_b = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:powerBase(), 100000000.0)"/>
		<xsl:text>, fn = </xsl:text>
		<xsl:value-of select="gkh:fmt($frequency, 60.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-94, 80}, {-60, 100}})));&#10;</xsl:text>
	</xsl:template>
</xsl:stylesheet>
