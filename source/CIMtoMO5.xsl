<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:md="http://iec.ch/TC57/61970-552/ModelDescription/1#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh md rdf">

	<xsl:output method="text" indent="no" encoding="UTF-8"/>

	<xsl:include href="imports/cim100/Package.xsl"/>
	<xsl:include href="imports/cim100/Buses.xsl"/>
	<xsl:include href="imports/cim100/Lines.xsl"/>
	<xsl:include href="imports/cim100/Transformers.xsl"/>
	<xsl:include href="imports/cim100/Shunts.xsl"/>
	<xsl:include href="imports/cim100/Loads.xsl"/>
	<xsl:include href="imports/cim100/SyncMachines.xsl"/>
	<xsl:include href="imports/cim100/Connections.xsl"/>
	<xsl:include href="imports/cim100/Generators.xsl"/>
	<xsl:include href="imports/cim100/EmtExtensions.xsl"/>

	<!-- Input parameters -->
	<xsl:param name="filename" as="xs:string"/>
	<xsl:param name="frequency" as="xs:double" select="60.0"/>
	<xsl:param name="bus" as="xs:string" select="''"/>
	<xsl:param name="resistance" as="xs:double" select="0.0"/>
	<xsl:param name="reactance" as="xs:double" select="0.1"/>
	<xsl:param name="time" as="xs:double" select="1.0"/>
	<xsl:param name="time2" as="xs:double" select="1.1"/>
	<xsl:param name="base" as="xs:double" select="100.0"/>
	<xsl:param name="systemName" as="xs:string" select="''"/>

	<!-- CGMES 3.0 (CIM100) 5-profile documents + optional IEEE P3743 EMT extension -->
	<xsl:variable name="DYPath" select="concat($filename, '_DY.xml')"/>
	<xsl:variable name="TPPath" select="concat($filename, '_TP.xml')"/>
	<xsl:variable name="SSHPath" select="concat($filename, '_SSH.xml')"/>
	<xsl:variable name="SVPath" select="concat($filename, '_SV.xml')"/>
	<xsl:variable name="EMTPath" select="concat($filename, '_EMT.xml')"/>

	<xsl:variable name="DY" select="if (doc-available($DYPath)) then document($DYPath) else ()"/>
	<xsl:variable name="TP" select="if (doc-available($TPPath)) then document($TPPath) else ()"/>
	<xsl:variable name="SSH" select="if (doc-available($SSHPath)) then document($SSHPath) else ()"/>
	<xsl:variable name="SV" select="if (doc-available($SVPath)) then document($SVPath) else ()"/>
	<xsl:variable name="EMT" select="if (doc-available($EMTPath)) then document($EMTPath) else ()"/>

	<xsl:variable name="EQ" select="/"/>
	<xsl:variable name="rdf" select="/rdf:RDF"/>

	<!-- Derive a valid Modelica package/model identifier -->
	<xsl:variable name="SystemName" as="xs:string">
		<xsl:choose>
			<xsl:when test="string-length(normalize-space($systemName)) > 0">
				<xsl:sequence select="gkh:compliantName($systemName)"/>
			</xsl:when>
			<xsl:when test="contains(/rdf:RDF/md:FullModel/md:Model.description, ' CGMES')">
				<xsl:sequence select="gkh:compliantName(substring-before(/rdf:RDF/md:FullModel/md:Model.description, ' CGMES'))"/>
			</xsl:when>
			<xsl:when test="string-length(normalize-space($filename)) > 0">
				<xsl:sequence select="gkh:compliantName(gkh:substring-after-last-match($filename, '[/\\]'))"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="gkh:compliantName(gkh:substring-after-last-match(/rdf:RDF/md:FullModel/md:Model.modelingAuthoritySet, '/'))"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- Core EQ lookup keys -->
	<xsl:key name="ByRdfId-Index" match="*[@rdf:ID]" use="@rdf:ID"/>
	<xsl:key name="BVolt-Index" match="cim:BaseVoltage" use="@rdf:ID"/>
	<xsl:key name="VoltLevel-Index" match="cim:VoltageLevel" use="@rdf:ID"/>
	<xsl:key name="ConnNode-Index" match="cim:ConnectivityNode" use="@rdf:ID"/>
	<xsl:key name="ConnNodeByRawName-Index" match="cim:ConnectivityNode" use="cim:IdentifiedObject.name"/>
	<xsl:key name="TxByRawName-Index" match="cim:PowerTransformer" use="if (string-length(normalize-space(cim:IdentifiedObject.name)) > 0) then cim:IdentifiedObject.name else cim:IdentifiedObject.description"/>
	<xsl:key name="TermByEquip-Index" match="cim:Terminal" use="substring(cim:Terminal.ConductingEquipment/@rdf:resource, 2)"/>
	<xsl:key name="EndByTx-Index" match="cim:PowerTransformerEnd" use="substring(cim:PowerTransformerEnd.PowerTransformer/@rdf:resource, 2)"/>
	<xsl:key name="TapByEnd-Index" match="cim:RatioTapChanger" use="substring(cim:RatioTapChanger.TransformerEnd/@rdf:resource, 2)"/>
	<xsl:key name="Lrc-Index" match="cim:LoadResponseCharacteristic" use="@rdf:ID"/>

	<!-- Unified Modelica identifier collision-detection key across top-level network components -->
	<xsl:key name="ModelicaName-Index"
		match="cim:ConnectivityNode | cim:ACLineSegment | cim:PowerTransformer | cim:LinearShuntCompensator | cim:ConformLoad | cim:NonConformLoad | cim:SynchronousMachine"
		use="gkh:baseModelicaName(.)"/>

	<!-- TP, SV, SSH, and DY cross-profile lookup keys (O(1) hash access for large grids) -->
	<xsl:key name="TP-ConnNode-Index" match="cim:ConnectivityNode" use="substring(@rdf:about, 2)"/>
	<xsl:key name="SV-VoltByTopo-Index" match="cim:SvVoltage" use="cim:SvVoltage.TopologicalNode/@rdf:resource"/>
	<xsl:key name="SV-PowerFlowByTerm-Index" match="cim:SvPowerFlow" use="substring(cim:SvPowerFlow.Terminal/@rdf:resource, 2)"/>
	<xsl:key name="SV-ShuntSecByShunt-Index" match="cim:SvShuntCompensatorSections" use="substring(cim:SvShuntCompensatorSections.ShuntCompensator/@rdf:resource, 2)"/>
	<xsl:key name="SV-TapStepByTc-Index" match="cim:SvTapStep" use="substring(cim:SvTapStep.TapChanger/@rdf:resource, 2)"/>
	<xsl:key name="SSH-Terminal-Index" match="cim:Terminal" use="substring(@rdf:about, 2)"/>
	<xsl:key name="SSH-Shunt-Index" match="cim:LinearShuntCompensator" use="substring(@rdf:about, 2)"/>
	<xsl:key name="SSH-TapChanger-Index" match="cim:RatioTapChanger" use="substring(@rdf:about, 2)"/>
	<xsl:key name="SSH-Load-Index" match="cim:ConformLoad | cim:NonConformLoad" use="substring(@rdf:about, 2)"/>
	<xsl:key name="SSH-SyncMachine-Index" match="cim:SynchronousMachine" use="substring(@rdf:about, 2)"/>
	<xsl:key name="DY-MachineTc-Index" match="cim:SynchronousMachineTimeConstantReactance" use="cim:SynchronousMachineDynamics.SynchronousMachine/@rdf:resource"/>
	<xsl:key name="DY-MachineSimple-Index" match="cim:SynchronousMachineSimplified" use="cim:SynchronousMachineDynamics.SynchronousMachine/@rdf:resource"/>
	<xsl:key name="DY-MachineUd-Index" match="cim:SynchronousMachineUserDefined" use="cim:SynchronousMachineDynamics.SynchronousMachine/@rdf:resource"/>
	<xsl:key name="DY-GovByMach-Index" match="*[cim:TurbineGovernorDynamics.SynchronousMachineDynamics]" use="cim:TurbineGovernorDynamics.SynchronousMachineDynamics/@rdf:resource"/>
	<xsl:key name="DY-ExcByMach-Index" match="*[cim:ExcitationSystemDynamics.SynchronousMachineDynamics]" use="cim:ExcitationSystemDynamics.SynchronousMachineDynamics/@rdf:resource"/>
	<xsl:key name="DY-PssByExc-Index" match="*[cim:PowerSystemStabilizerDynamics.ExcitationSystemDynamics]" use="cim:PowerSystemStabilizerDynamics.ExcitationSystemDynamics/@rdf:resource"/>
	<xsl:key name="DY-VCompByExc-Index" match="cim:VCompIEEEType1" use="substring(cim:VoltageCompensatorDynamics.ExcitationSystemDynamics/@rdf:resource, 2)"/>
	<xsl:key name="DY-PpdByOwnerParam-Index" match="cim:ProprietaryParameterDynamics" use="concat(substring((cim:ProprietaryParameterDynamics.ExcitationSystemUserDefined | cim:ProprietaryParameterDynamics.TurbineGovernorUserDefined | cim:ProprietaryParameterDynamics.PowerSystemStabilizerUserDefined | cim:ProprietaryParameterDynamics.SynchronousMachineUserDefined)[1]/@rdf:resource, 2), '#', if (cim:ProprietaryParameterDynamics.parameterNumber castable as xs:integer) then xs:integer(cim:ProprietaryParameterDynamics.parameterNumber) else -1)"/>

	<!-- Helper functions -->
	<xsl:function name="gkh:compliantName" as="xs:string">
		<xsl:param name="input" as="xs:string?"/>
		<xsl:variable name="clean" select="replace(normalize-space($input), '[^a-zA-Z0-9_]', '_')"/>
		<xsl:choose>
			<xsl:when test="string-length($clean) = 0">
				<xsl:sequence select="'M_UNNAMED'"/>
			</xsl:when>
			<xsl:when test="matches($clean, '^\d')">
				<xsl:sequence select="concat('B', $clean)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$clean"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<!-- Computes the base Modelica identifier for a top-level network component -->
	<xsl:function name="gkh:baseModelicaName" as="xs:string">
		<xsl:param name="elem" as="element()"/>
		<xsl:choose>
			<xsl:when test="$elem/self::cim:ConnectivityNode">
				<xsl:sequence select="gkh:compliantName($elem/cim:IdentifiedObject.name)"/>
			</xsl:when>
			<xsl:when test="$elem/self::cim:ACLineSegment">
				<xsl:sequence select="gkh:compliantName(concat('L_', $elem/cim:IdentifiedObject.name))"/>
			</xsl:when>
			<xsl:when test="$elem/self::cim:PowerTransformer">
				<xsl:sequence select="gkh:compliantName(concat('T_', if (string-length(normalize-space($elem/cim:IdentifiedObject.name)) > 0) then $elem/cim:IdentifiedObject.name else $elem/cim:IdentifiedObject.description))"/>
			</xsl:when>
			<xsl:when test="$elem/self::cim:LinearShuntCompensator">
				<xsl:sequence select="gkh:compliantName(concat('SH_', $elem/cim:IdentifiedObject.name))"/>
			</xsl:when>
			<xsl:when test="$elem/self::cim:ConformLoad">
				<xsl:sequence select="gkh:compliantName(concat('CL_', $elem/cim:IdentifiedObject.name))"/>
			</xsl:when>
			<xsl:when test="$elem/self::cim:NonConformLoad">
				<xsl:sequence select="gkh:compliantName(concat('NCL_', $elem/cim:IdentifiedObject.name))"/>
			</xsl:when>
			<xsl:when test="$elem/self::cim:SynchronousMachine">
				<xsl:sequence select="gkh:compliantName(concat('gen_', $elem/cim:IdentifiedObject.name))"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="gkh:compliantName($elem/cim:IdentifiedObject.name)"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<!-- Returns true only for the first occurrence of an @rdf:ID in EQ (guards against duplicate elements) -->
	<xsl:function name="gkh:isFirstWithId" as="xs:boolean">
		<xsl:param name="elem" as="element()"/>
		<xsl:sequence select="empty($elem/@rdf:ID) or (key('ByRdfId-Index', $elem/@rdf:ID, $EQ)[1] is $elem)"/>
	</xsl:function>

	<!-- Returns $candidate unchanged if unique and not reserved; otherwise appends an 8-char @rdf:ID suffix -->
	<xsl:function name="gkh:uniqueName" as="xs:string">
		<xsl:param name="elem" as="element()"/>
		<xsl:param name="candidate" as="xs:string"/>
		<xsl:variable name="reserved" select="('algorithm','and','annotation','assert','block','break','class','connect','connector','constant','constrainedby','der','discrete','each','else','elseif','elsewhen','encapsulated','end','enumeration','equation','expandable','extends','external','false','final','flow','for','function','if','import','impure','in','initial','inner','input','loop','model','not','operator','or','outer','output','package','parameter','partial','protected','public','pure','record','redeclare','replaceable','return','stream','then','true','type','when','while','within','SysData','Fault')"/>
		<xsl:variable name="matches" select="key('ModelicaName-Index', $candidate, $EQ)[gkh:isFirstWithId(.)]"/>
		<xsl:choose>
			<xsl:when test="count($matches) > 1 or ($candidate = $reserved)">
				<xsl:variable name="idSuffix" select="substring(replace(string($elem/@rdf:ID), '[^a-zA-Z0-9]', ''), 1, 8)"/>
				<xsl:sequence select="concat($candidate, '_', $idSuffix)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$candidate"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<!-- Extracts PSS/E model name from EMTtoOpenIPSL naming "{ModelName}_{Bus}_{Id}" or returns input if no underscore -->
	<xsl:function name="gkh:modelName" as="xs:string">
		<xsl:param name="input" as="xs:string?"/>
		<xsl:variable name="trimmed" select="normalize-space($input)"/>
		<xsl:choose>
			<xsl:when test="contains($trimmed, '_')">
				<xsl:sequence select="substring-before($trimmed, '_')"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$trimmed"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<xsl:function name="gkh:fmt" as="xs:string">
		<xsl:param name="value" as="item()?"/>
		<xsl:param name="default" as="xs:double"/>
		<xsl:variable name="num" select="number($value)"/>
		<xsl:choose>
			<xsl:when test="string($num) = 'NaN' or empty($value)">
				<xsl:sequence select="format-number($default, '0.0########')"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="format-number($num, '0.0########')"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<xsl:function name="gkh:defaultNumbers" as="xs:double">
		<xsl:param name="input" as="xs:double?"/>
		<xsl:param name="default" as="xs:double"/>
		<xsl:choose>
			<xsl:when test="empty($input) or string($input) = 'NaN' or $input = 0">
				<xsl:sequence select="$default"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$input"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<xsl:function name="gkh:substring-after-last-match" as="xs:string">
		<xsl:param name="arg" as="xs:string?"/>
		<xsl:param name="regex" as="xs:string"/>
		<xsl:sequence select="replace($arg, concat('^.*', $regex), '')"/>
	</xsl:function>

	<xsl:function name="gkh:powerBase" as="xs:double">
		<xsl:sequence select="$base * 1000000.0"/>
	</xsl:function>

	<!-- Base impedance in Ohms: V_kV^2 / S_MVA -->
	<xsl:function name="gkh:baseImpedance" as="xs:double">
		<xsl:param name="basePowerMva" as="xs:double?"/>
		<xsl:param name="voltageKv" as="xs:double"/>
		<xsl:sequence select="($voltageKv * $voltageKv) div gkh:defaultNumbers($basePowerMva, $base)"/>
	</xsl:function>

	<xsl:function name="gkh:baseVoltage" as="xs:double">
		<xsl:param name="voltageCode" as="xs:string?"/>
		<xsl:variable name="v" select="if (exists($voltageCode)) then key('BVolt-Index', $voltageCode, $EQ)/cim:BaseVoltage.nominalVoltage else ()"/>
		<xsl:sequence select="if (exists($v)) then xs:double($v[1]) else 1.0"/>
	</xsl:function>

	<xsl:function name="gkh:vlBaseVoltage" as="xs:double">
		<xsl:param name="voltageLevelId" as="xs:string?"/>
		<xsl:variable name="bvId" select="if (exists($voltageLevelId)) then key('VoltLevel-Index', $voltageLevelId, $EQ)/cim:VoltageLevel.BaseVoltage/substring(@rdf:resource, 2) else ()"/>
		<xsl:sequence select="gkh:baseVoltage($bvId[1])"/>
	</xsl:function>

	<xsl:function name="gkh:CNfromCE" as="xs:string?">
		<xsl:param name="conductEquipCode" as="xs:string"/>
		<xsl:sequence select="(key('TermByEquip-Index', $conductEquipCode, $EQ)/cim:Terminal.ConnectivityNode/substring(@rdf:resource, 2))[1]"/>
	</xsl:function>

	<xsl:function name="gkh:TMfromCE" as="xs:string?">
		<xsl:param name="conductEquipCode" as="xs:string"/>
		<xsl:sequence select="(key('TermByEquip-Index', $conductEquipCode, $EQ)/@rdf:ID)[1]"/>
	</xsl:function>

	<xsl:function name="gkh:CNVoltTree" as="element()?">
		<xsl:param name="connectivityCode" as="xs:string?"/>
		<xsl:variable name="topoCode" select="if (exists($TP) and exists($connectivityCode)) then (key('TP-ConnNode-Index', $connectivityCode, $TP)/cim:ConnectivityNode.TopologicalNode/@rdf:resource)[1] else ()"/>
		<xsl:sequence select="if (exists($SV) and exists($topoCode)) then (key('SV-VoltByTopo-Index', $topoCode, $SV))[1] else ()"/>
	</xsl:function>

	<xsl:function name="gkh:TMLoadTree" as="element()?">
		<xsl:param name="terminalCode" as="xs:string?"/>
		<xsl:sequence select="if (exists($SV) and exists($terminalCode)) then (key('SV-PowerFlowByTerm-Index', $terminalCode, $SV))[1] else ()"/>
	</xsl:function>

	<xsl:function name="gkh:terminalConnected" as="xs:boolean">
		<xsl:param name="terminalCode" as="xs:string?"/>
		<xsl:variable name="conn" select="if (exists($SSH) and exists($terminalCode)) then (key('SSH-Terminal-Index', $terminalCode, $SSH)/cim:ACDCTerminal.connected)[1] else ()"/>
		<xsl:sequence select="if (exists($conn)) then (lower-case(normalize-space(string($conn))) = 'true') else true()"/>
	</xsl:function>

	<xsl:function name="gkh:equipInService" as="xs:boolean">
		<xsl:param name="equipId" as="xs:string"/>
		<xsl:variable name="terms" select="key('TermByEquip-Index', $equipId, $EQ)"/>
		<xsl:sequence select="if (empty($terms)) then true() else (some $t in $terms satisfies gkh:terminalConnected($t/@rdf:ID))"/>
	</xsl:function>

	<xsl:function name="gkh:shuntSections" as="xs:double">
		<xsl:param name="shuntId" as="xs:string"/>
		<xsl:param name="normalSections" as="xs:double?"/>
		<xsl:variable name="svSec" select="if (exists($SV)) then (key('SV-ShuntSecByShunt-Index', $shuntId, $SV)/cim:SvShuntCompensatorSections.sections)[1] else ()"/>
		<xsl:variable name="sshSec" select="if (exists($SSH)) then (key('SSH-Shunt-Index', $shuntId, $SSH)/cim:ShuntCompensator.sections)[1] else ()"/>
		<xsl:choose>
			<xsl:when test="exists($svSec)">
				<xsl:sequence select="xs:double($svSec)"/>
			</xsl:when>
			<xsl:when test="exists($sshSec)">
				<xsl:sequence select="xs:double($sshSec)"/>
			</xsl:when>
			<xsl:when test="exists($normalSections)">
				<xsl:sequence select="$normalSections"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="1.0"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<xsl:function name="gkh:tapchanger" as="element()?">
		<xsl:param name="transEndCode" as="xs:string"/>
		<xsl:sequence select="(key('TapByEnd-Index', $transEndCode, $EQ))[1]"/>
	</xsl:function>

	<xsl:function name="gkh:tapPosition" as="xs:double?">
		<xsl:param name="tapChangerCode" as="xs:string?"/>
		<xsl:variable name="svPos" select="if (exists($SV) and exists($tapChangerCode)) then (key('SV-TapStepByTc-Index', $tapChangerCode, $SV)/cim:SvTapStep.position)[1] else ()"/>
		<xsl:variable name="sshPos" select="if (exists($SSH) and exists($tapChangerCode)) then (key('SSH-TapChanger-Index', $tapChangerCode, $SSH)/cim:TapChanger.step)[1] else ()"/>
		<xsl:choose>
			<xsl:when test="exists($svPos)">
				<xsl:sequence select="xs:double($svPos)"/>
			</xsl:when>
			<xsl:when test="exists($sshPos)">
				<xsl:sequence select="xs:double($sshPos)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="()"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<xsl:function name="gkh:vcompTr" as="xs:double">
		<xsl:param name="exciterId" as="xs:string"/>
		<xsl:variable name="tr" select="if (exists($DY)) then (key('DY-VCompByExc-Index', $exciterId, $DY)/cim:VCompIEEEType1.tr)[1] else ()"/>
		<xsl:sequence select="if (exists($tr)) then xs:double($tr) else 0.0"/>
	</xsl:function>

	<xsl:function name="gkh:ppdValue" as="xs:string">
		<xsl:param name="ownerId" as="xs:string"/>
		<xsl:param name="paramNum" as="xs:integer"/>
		<xsl:param name="default" as="xs:string"/>
		<xsl:variable name="ppd" select="if (exists($DY)) then (key('DY-PpdByOwnerParam-Index', concat($ownerId, '#', $paramNum), $DY))[1] else ()"/>
		<xsl:choose>
			<xsl:when test="exists($ppd/cim:ProprietaryParameterDynamics.floatParameterValue)">
				<xsl:sequence select="gkh:fmt($ppd/cim:ProprietaryParameterDynamics.floatParameterValue, 0.0)"/>
			</xsl:when>
			<xsl:when test="exists($ppd/cim:ProprietaryParameterDynamics.integerParameterValue)">
				<xsl:sequence select="normalize-space($ppd/cim:ProprietaryParameterDynamics.integerParameterValue)"/>
			</xsl:when>
			<xsl:when test="exists($ppd/cim:ProprietaryParameterDynamics.booleanParameterValue)">
				<xsl:sequence select="lower-case(normalize-space($ppd/cim:ProprietaryParameterDynamics.booleanParameterValue))"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$default"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>

	<xsl:template match="/rdf:RDF">
		<xsl:text>package </xsl:text>
		<xsl:apply-templates select="md:FullModel"/>

		<xsl:text>&#10;// -- Buses:&#10;</xsl:text>
		<xsl:apply-templates select="cim:ConnectivityNode"/>

		<xsl:text>&#10;// -- Lines:&#10;</xsl:text>
		<xsl:apply-templates select="cim:ACLineSegment"/>

		<xsl:text>&#10;// -- Transformers:&#10;</xsl:text>
		<xsl:apply-templates select="cim:PowerTransformer"/>

		<xsl:text>&#10;// -- Linear Shunt Compensators:&#10;</xsl:text>
		<xsl:apply-templates select="cim:LinearShuntCompensator"/>

		<xsl:text>&#10;// -- Conform Loads:&#10;</xsl:text>
		<xsl:apply-templates select="cim:ConformLoad"/>

		<xsl:text>&#10;// -- Non-Conform Loads:&#10;</xsl:text>
		<xsl:apply-templates select="cim:NonConformLoad"/>

		<xsl:text>&#10;// -- Synchronous Machines:&#10;</xsl:text>
		<xsl:apply-templates select="cim:SynchronousMachine" mode="overall"/>

		<xsl:call-template name="EmitEmtComponents"/>

		<xsl:if test="string-length(normalize-space($bus)) > 0">
			<xsl:text>&#10;// -- Fault Event:&#10;  OpenIPSL.Electrical.Events.PwFault Fault(R = </xsl:text>
			<xsl:value-of select="gkh:fmt($resistance, 0.0)"/>
			<xsl:text>, X = </xsl:text>
			<xsl:value-of select="gkh:fmt($reactance, 0.1)"/>
			<xsl:text>, t1 = </xsl:text>
			<xsl:value-of select="gkh:fmt($time, 1.0)"/>
			<xsl:text>, t2 = </xsl:text>
			<xsl:value-of select="gkh:fmt($time2, 1.1)"/>
			<xsl:text>);&#10;</xsl:text>
		</xsl:if>

		<xsl:text>&#10;equation&#10;</xsl:text>
		<xsl:apply-templates select="cim:Terminal"/>
		<xsl:call-template name="EmitThreeWindingStarConnections"/>
		<xsl:call-template name="EmitEmtConnections"/>

		<xsl:if test="string-length(normalize-space($bus)) > 0">
			<xsl:text>  // -- Connect fault event:&#10;  connect(Fault.p, </xsl:text>
			<xsl:value-of select="gkh:compliantName($bus)"/>
			<xsl:text>.p);&#10;</xsl:text>
		</xsl:if>

		<xsl:text>  annotation(experiment(StopTime = 10), preferredView = "info");&#10;end </xsl:text>
		<xsl:value-of select="$SystemName"/>
		<xsl:text>;&#10;&#10;package Generators "Library of machine models translated automatically from CGMES 3.0 (CIM100) using XSLT_OpenIPSL."&#10;</xsl:text>
		<xsl:apply-templates select="cim:SynchronousMachine" mode="individual"/>
		<xsl:text>&#10;end Generators;&#10;&#10;  annotation(uses(Modelica(version = "4.0.0"), Complex(version = "4.0.0"), OpenIPSL(version = "3.1.0")), Documentation(info = "&lt;html&gt;This package contains power system models translated from CGMES 3.0 (CIM100) using XSLT_OpenIPSL.&lt;/html&gt;"));&#10;end </xsl:text>
		<xsl:value-of select="$SystemName"/>
		<xsl:text>_package;&#10;</xsl:text>
	</xsl:template>
</xsl:stylesheet>
