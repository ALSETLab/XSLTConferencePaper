<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:key name="Bus-Index" match="cim:BusbarSection" use="@rdf:ID"/>
	<xsl:key name="Sync-Index" match="cim:SynchronousMachine" use="@rdf:ID"/>
	<xsl:key name="CLoad-Index" match="cim:ConformLoad" use="@rdf:ID"/>
	<xsl:key name="NCLoad-Index" match="cim:NonConformLoad" use="@rdf:ID"/>
	<xsl:key name="Shunt-Index" match="cim:LinearShuntCompensator" use="@rdf:ID"/>
	<xsl:key name="Line-Index" match="cim:ACLineSegment" use="@rdf:ID"/>
	<xsl:key name="Trans-Index" match="cim:PowerTransformer" use="@rdf:ID"/>

	<xsl:template match="cim:Terminal">
		<xsl:variable name="equipId" select="substring(cim:Terminal.ConductingEquipment/@rdf:resource, 2)"/>
		<xsl:variable name="cnId" select="substring(cim:Terminal.ConnectivityNode/@rdf:resource, 2)"/>
		<xsl:if test="gkh:isFirstWithId(.) and exists(key('ConnNode-Index', $cnId)) and not(key('Bus-Index', $equipId)) and gkh:terminalConnected(@rdf:ID) and gkh:equipInService($equipId)">
			<xsl:variable name="cn" select="(key('ConnNode-Index', $cnId))[1]"/>
			<xsl:variable name="busName" select="gkh:uniqueName($cn, gkh:compliantName($cn/cim:IdentifiedObject.name))"/>
			<xsl:variable name="seq" select="normalize-space(cim:ACDCTerminal.sequenceNumber)"/>
			<xsl:choose>
				<xsl:when test="key('Sync-Index', $equipId)">
					<xsl:variable name="eq" select="(key('Sync-Index', $equipId))[1]"/>
					<xsl:text>  connect(</xsl:text>
					<xsl:value-of select="$busName"/>
					<xsl:text>.p, </xsl:text>
					<xsl:value-of select="gkh:uniqueName($eq, gkh:compliantName(concat('gen_', $eq/cim:IdentifiedObject.name)))"/>
					<xsl:text>.p);&#10;</xsl:text>
				</xsl:when>
				<xsl:when test="key('CLoad-Index', $equipId)">
					<xsl:variable name="eq" select="(key('CLoad-Index', $equipId))[1]"/>
					<xsl:text>  connect(</xsl:text>
					<xsl:value-of select="$busName"/>
					<xsl:text>.p, </xsl:text>
					<xsl:value-of select="gkh:uniqueName($eq, gkh:compliantName(concat('CL_', $eq/cim:IdentifiedObject.name)))"/>
					<xsl:text>.p);&#10;</xsl:text>
				</xsl:when>
				<xsl:when test="key('NCLoad-Index', $equipId)">
					<xsl:variable name="eq" select="(key('NCLoad-Index', $equipId))[1]"/>
					<xsl:text>  connect(</xsl:text>
					<xsl:value-of select="$busName"/>
					<xsl:text>.p, </xsl:text>
					<xsl:value-of select="gkh:uniqueName($eq, gkh:compliantName(concat('NCL_', $eq/cim:IdentifiedObject.name)))"/>
					<xsl:text>.p);&#10;</xsl:text>
				</xsl:when>
				<xsl:when test="key('Shunt-Index', $equipId)">
					<xsl:variable name="eq" select="(key('Shunt-Index', $equipId))[1]"/>
					<xsl:text>  connect(</xsl:text>
					<xsl:value-of select="$busName"/>
					<xsl:text>.p, </xsl:text>
					<xsl:value-of select="gkh:uniqueName($eq, gkh:compliantName(concat('SH_', $eq/cim:IdentifiedObject.name)))"/>
					<xsl:text>.p);&#10;</xsl:text>
				</xsl:when>
				<xsl:when test="key('Line-Index', $equipId)">
					<xsl:variable name="eq" select="(key('Line-Index', $equipId))[1]"/>
					<xsl:text>  connect(</xsl:text>
					<xsl:value-of select="$busName"/>
					<xsl:text>.p, </xsl:text>
					<xsl:value-of select="gkh:uniqueName($eq, gkh:compliantName(concat('L_', $eq/cim:IdentifiedObject.name)))"/>
					<xsl:value-of select="if ($seq = '1') then '.p' else '.n'"/>
					<xsl:text>);&#10;</xsl:text>
				</xsl:when>
				<xsl:when test="key('Trans-Index', $equipId)">
					<xsl:variable name="tx" select="(key('Trans-Index', $equipId))[1]"/>
					<xsl:variable name="ends" select="key('EndByTx-Index', $equipId)"/>
					<xsl:variable name="txBaseName" select="if (string-length(normalize-space($tx/cim:IdentifiedObject.name)) > 0) then $tx/cim:IdentifiedObject.name else $tx/cim:IdentifiedObject.description"/>
					<xsl:variable name="txUniqueName" select="gkh:uniqueName($tx, gkh:compliantName(concat('T_', $txBaseName)))"/>
					<xsl:choose>
						<xsl:when test="count($ends) = 2">
							<xsl:text>  connect(</xsl:text>
							<xsl:value-of select="$busName"/>
							<xsl:text>.p, </xsl:text>
							<xsl:value-of select="$txUniqueName"/>
							<xsl:value-of select="if ($seq = '1') then '.p' else '.n'"/>
							<xsl:text>);&#10;</xsl:text>
						</xsl:when>
						<xsl:when test="count($ends) = 3">
							<xsl:text>  connect(</xsl:text>
							<xsl:value-of select="$busName"/>
							<xsl:text>.p, </xsl:text>
							<xsl:value-of select="concat($txUniqueName, '_W', $seq)"/>
							<xsl:text>.p);&#10;</xsl:text>
						</xsl:when>
					</xsl:choose>
				</xsl:when>
			</xsl:choose>
		</xsl:if>
	</xsl:template>

	<!-- Connects the secondary (.n) pins of 3-winding transformer star legs to the virtual *_STAR bus -->
	<xsl:template name="EmitThreeWindingStarConnections">
		<xsl:for-each select="$rdf/cim:PowerTransformer">
			<xsl:if test="gkh:isFirstWithId(.) and gkh:equipInService(@rdf:ID)">
				<xsl:variable name="tx" select="."/>
				<xsl:variable name="ends" select="key('EndByTx-Index', @rdf:ID)"/>
				<xsl:if test="count($ends) = 3">
					<xsl:variable name="txBaseName" select="if (string-length(normalize-space(cim:IdentifiedObject.name)) > 0) then cim:IdentifiedObject.name else cim:IdentifiedObject.description"/>
					<xsl:variable name="txUniqueName" select="gkh:uniqueName($tx, gkh:compliantName(concat('T_', $txBaseName)))"/>
					<xsl:variable name="sameNameTx3" select="key('TxByRawName-Index', $txBaseName, $EQ)[gkh:isFirstWithId(.) and count(key('EndByTx-Index', @rdf:ID, $EQ)) = 3]"/>
					<xsl:variable name="ord" select="count($sameNameTx3[. &lt;&lt; $tx]) + 1"/>
					<xsl:variable name="starCns" select="key('ConnNodeByRawName-Index', concat($txBaseName, '_STAR'), $EQ)[gkh:isFirstWithId(.)]"/>
					<xsl:variable name="starCn" select="($starCns[$ord], $starCns[1])[1]"/>
					<xsl:variable name="starBusName" select="if (exists($starCn)) then gkh:uniqueName($starCn, gkh:compliantName($starCn/cim:IdentifiedObject.name)) else gkh:compliantName(concat($txBaseName, '_STAR'))"/>
					<xsl:for-each select="$ends">
						<xsl:sort select="xs:integer(cim:TransformerEnd.endNumber)"/>
						<xsl:variable name="endNum" select="xs:integer(cim:TransformerEnd.endNumber)"/>
						<xsl:text>  connect(</xsl:text>
						<xsl:value-of select="concat($txUniqueName, '_W', $endNum)"/>
						<xsl:text>.n, </xsl:text>
						<xsl:value-of select="$starBusName"/>
						<xsl:text>.p);&#10;</xsl:text>
					</xsl:for-each>
				</xsl:if>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
</xsl:stylesheet>
