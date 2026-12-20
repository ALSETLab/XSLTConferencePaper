<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<!-- Computes off-nominal tap ratio in pu on bus base voltage -->
	<xsl:function name="gkh:endTapRatio" as="xs:double">
		<xsl:param name="end" as="element()"/>
		<xsl:variable name="baseKv" select="gkh:baseVoltage(substring($end/cim:TransformerEnd.BaseVoltage/@rdf:resource, 2))"/>
		<xsl:variable name="ratedU" select="gkh:defaultNumbers(xs:double($end/cim:PowerTransformerEnd.ratedU), $baseKv)"/>
		<xsl:variable name="rtc" select="gkh:tapchanger($end/@rdf:ID)"/>
		<xsl:variable name="pos" select="if (exists($rtc)) then gkh:tapPosition($rtc/@rdf:ID) else ()"/>
		<xsl:choose>
			<xsl:when test="exists($rtc) and exists($pos)">
				<xsl:variable name="neutralU" select="gkh:defaultNumbers(xs:double($rtc/cim:TapChanger.neutralU), $ratedU)"/>
				<xsl:variable name="neutralStep" select="xs:double($rtc/cim:TapChanger.neutralStep)"/>
				<xsl:variable name="stepIncPct" select="xs:double($rtc/cim:RatioTapChanger.stepVoltageIncrement)"/>
				<xsl:sequence select="($neutralU * (1.0 + ($pos - $neutralStep) * ($stepIncPct div 100.0))) div $baseKv"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$ratedU div $baseKv"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<xsl:template match="cim:PowerTransformer">
		<xsl:if test="gkh:isFirstWithId(.) and gkh:equipInService(@rdf:ID)">
			<xsl:variable name="ends" select="key('EndByTx-Index', @rdf:ID)"/>
			<xsl:variable name="txBaseName" select="if (string-length(normalize-space(cim:IdentifiedObject.name)) > 0) then cim:IdentifiedObject.name else cim:IdentifiedObject.description"/>
			<xsl:variable name="txUniqueName" select="gkh:uniqueName(., gkh:compliantName(concat('T_', $txBaseName)))"/>
			<xsl:choose>
				<!-- 2-Winding Transformer -->
				<xsl:when test="count($ends) = 2">
					<xsl:variable name="end1" select="$ends[xs:integer(cim:TransformerEnd.endNumber) = 1][1]"/>
					<xsl:variable name="end2" select="$ends[xs:integer(cim:TransformerEnd.endNumber) = 2][1]"/>
					<xsl:variable name="baseKv1" select="gkh:baseVoltage(substring($end1/cim:TransformerEnd.BaseVoltage/@rdf:resource, 2))"/>
					<xsl:variable name="baseKv2" select="gkh:baseVoltage(substring($end2/cim:TransformerEnd.BaseVoltage/@rdf:resource, 2))"/>
					<xsl:variable name="ratedU1" select="gkh:defaultNumbers(xs:double($end1/cim:PowerTransformerEnd.ratedU), $baseKv1)"/>
					<xsl:variable name="ratedU2" select="gkh:defaultNumbers(xs:double($end2/cim:PowerTransformerEnd.ratedU), $baseKv2)"/>
					<xsl:variable name="zBase1" select="gkh:baseImpedance($base, $ratedU1)"/>
					<xsl:variable name="rPu" select="xs:double($end1/cim:PowerTransformerEnd.r) div $zBase1"/>
					<xsl:variable name="xPu" select="xs:double($end1/cim:PowerTransformerEnd.x) div $zBase1"/>
					<xsl:variable name="gPu" select="xs:double($end1/cim:PowerTransformerEnd.g) * $zBase1"/>
					<xsl:variable name="bPu" select="xs:double($end1/cim:PowerTransformerEnd.b) * $zBase1"/>
					<xsl:variable name="t1" select="gkh:endTapRatio($end1)"/>
					<xsl:variable name="t2" select="gkh:endTapRatio($end2)"/>
					<xsl:variable name="ang1Rad" select="if (exists($end1/cim:PowerTransformerEnd.phaseAngleClock)) then (xs:double($end1/cim:PowerTransformerEnd.phaseAngleClock) * 30.0 * 3.141592653589793 div 180.0) else 0.0"/>
					<xsl:text>  OpenIPSL.Electrical.Branches.PSSE.TwoWindingTransformer </xsl:text>
					<xsl:value-of select="$txUniqueName"/>
					<xsl:text>(CZ = 1, CW = 1, R = </xsl:text>
					<xsl:value-of select="gkh:fmt($rPu, 0.0)"/>
					<xsl:text>, X = </xsl:text>
					<xsl:value-of select="gkh:fmt($xPu, 0.0)"/>
					<xsl:text>, G = </xsl:text>
					<xsl:value-of select="gkh:fmt($gPu, 0.0)"/>
					<xsl:text>, B = </xsl:text>
					<xsl:value-of select="gkh:fmt($bPu, 0.0)"/>
					<xsl:text>, t1 = </xsl:text>
					<xsl:value-of select="gkh:fmt($t1, 1.0)"/>
					<xsl:text>, t2 = </xsl:text>
					<xsl:value-of select="gkh:fmt($t2, 1.0)"/>
					<xsl:text>, VB1 = </xsl:text>
					<xsl:value-of select="gkh:fmt($baseKv1 * 1000.0, 1000.0)"/>
					<xsl:text>, VB2 = </xsl:text>
					<xsl:value-of select="gkh:fmt($baseKv2 * 1000.0, 1000.0)"/>
					<xsl:text>, VNOM1 = </xsl:text>
					<xsl:value-of select="gkh:fmt($ratedU1 * 1000.0, 0.0)"/>
					<xsl:text>, VNOM2 = </xsl:text>
					<xsl:value-of select="gkh:fmt($ratedU2 * 1000.0, 0.0)"/>
					<xsl:if test="abs($ang1Rad) > 1e-9">
						<xsl:text>, ANG1 = </xsl:text>
						<xsl:value-of select="gkh:fmt($ang1Rad, 0.0)"/>
					</xsl:if>
					<xsl:text>);&#10;</xsl:text>
				</xsl:when>

				<!-- 3-Winding Transformer: decomposed into 3 TwoWindingTransformers connected to the *_STAR bus -->
				<xsl:when test="count($ends) = 3">
					<xsl:for-each select="$ends">
						<xsl:sort select="xs:integer(cim:TransformerEnd.endNumber)"/>
						<xsl:variable name="endNum" select="xs:integer(cim:TransformerEnd.endNumber)"/>
						<xsl:variable name="baseKv" select="gkh:baseVoltage(substring(cim:TransformerEnd.BaseVoltage/@rdf:resource, 2))"/>
						<xsl:variable name="ratedU" select="gkh:defaultNumbers(xs:double(cim:PowerTransformerEnd.ratedU), $baseKv)"/>
						<xsl:variable name="zBase" select="gkh:baseImpedance($base, $ratedU)"/>
						<xsl:variable name="rPu" select="xs:double(cim:PowerTransformerEnd.r) div $zBase"/>
						<xsl:variable name="xPu" select="xs:double(cim:PowerTransformerEnd.x) div $zBase"/>
						<xsl:variable name="gPu" select="xs:double(cim:PowerTransformerEnd.g) * $zBase"/>
						<xsl:variable name="bPu" select="xs:double(cim:PowerTransformerEnd.b) * $zBase"/>
						<xsl:variable name="tW" select="gkh:endTapRatio(.)"/>
						<xsl:variable name="angRad" select="if (exists(cim:PowerTransformerEnd.phaseAngleClock)) then (xs:double(cim:PowerTransformerEnd.phaseAngleClock) * 30.0 * 3.141592653589793 div 180.0) else 0.0"/>
						<xsl:text>  OpenIPSL.Electrical.Branches.PSSE.TwoWindingTransformer </xsl:text>
						<xsl:value-of select="concat($txUniqueName, '_W', $endNum)"/>
						<xsl:text>(CZ = 1, CW = 1, R = </xsl:text>
						<xsl:value-of select="gkh:fmt($rPu, 0.0)"/>
						<xsl:text>, X = </xsl:text>
						<xsl:value-of select="gkh:fmt($xPu, 0.0)"/>
						<xsl:text>, G = </xsl:text>
						<xsl:value-of select="gkh:fmt($gPu, 0.0)"/>
						<xsl:text>, B = </xsl:text>
						<xsl:value-of select="gkh:fmt($bPu, 0.0)"/>
						<xsl:text>, t1 = </xsl:text>
						<xsl:value-of select="gkh:fmt($tW, 1.0)"/>
						<xsl:text>, t2 = 1.0, VB1 = </xsl:text>
						<xsl:value-of select="gkh:fmt($baseKv * 1000.0, 1000.0)"/>
						<xsl:text>, VB2 = </xsl:text>
						<xsl:value-of select="gkh:fmt($baseKv * 1000.0, 1000.0)"/>
						<xsl:if test="abs($angRad) > 1e-9">
							<xsl:text>, ANG1 = </xsl:text>
							<xsl:value-of select="gkh:fmt($angRad, 0.0)"/>
						</xsl:if>
						<xsl:text>);&#10;</xsl:text>
					</xsl:for-each>
				</xsl:when>
			</xsl:choose>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
