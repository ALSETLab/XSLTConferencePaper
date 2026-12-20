<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:emt="http://ieee.org/P3743/EMT#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim emt gkh rdf">

	<xsl:output method="text" indent="no"/>

	<!--
		IEEE P3743 EMT Extension Hooks (Step 2 integration point).
		When an optional *_EMT.xml profile or inline emt:* elements are present in the input,
		these templates emit documented Modelica annotations/metadata without disrupting
		pure CGMES 3.0 (CIM100) RMS/phasor translations.
	-->
	<xsl:template name="EmitEmtComponents">
		<xsl:variable name="emtNodes" select="($EMT/rdf:RDF/emt:*, $rdf/emt:*)"/>
		<xsl:if test="exists($emtNodes)">
			<xsl:text>&#10;// -- IEEE P3743 EMT Extensions (</xsl:text>
			<xsl:value-of select="count($emtNodes)"/>
			<xsl:text> element(s) detected):&#10;</xsl:text>
			<xsl:for-each select="$emtNodes">
				<xsl:text>  // EMT [</xsl:text>
				<xsl:value-of select="local-name()"/>
				<xsl:text>] </xsl:text>
				<xsl:value-of select="if (exists(cim:IdentifiedObject.name)) then cim:IdentifiedObject.name else @rdf:ID"/>
				<xsl:text>&#10;</xsl:text>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>

	<xsl:template name="EmitEmtConnections">
		<xsl:variable name="emtNodes" select="($EMT/rdf:RDF/emt:*, $rdf/emt:*)"/>
		<xsl:if test="exists($emtNodes)">
			<xsl:text>  // -- IEEE P3743 EMT extension connections placeholder&#10;</xsl:text>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
