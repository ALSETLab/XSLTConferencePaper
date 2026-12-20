<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:output method="text" indent="no"/>

	<!-- SEXS (ExcSEXS) -->
	<xsl:template match="cim:ExcSEXS">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.SEXS exciter(T_AT_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSEXS.tatb, 0.1)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSEXS.tb, 1.0)"/>
		<xsl:text>, K = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSEXS.k, 100.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSEXS.te, 0.1)"/>
		<xsl:text>, E_MIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSEXS.emin, -10.0)"/>
		<xsl:text>, E_MAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSEXS.emax, 10.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- SCRX (ExcSCRX) -->
	<xsl:template match="cim:ExcSCRX">
		<xsl:variable name="cswitchVal" select="if (lower-case(normalize-space(cim:ExcSCRX.cswitch)) = 'true') then 'true' else 'false'"/>
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.SCRX exciter(T_AT_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSCRX.tatb, 0.1)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSCRX.tb, 1.0)"/>
		<xsl:text>, K = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSCRX.k, 100.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSCRX.te, 0.005)"/>
		<xsl:text>, E_MIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSCRX.emin, -10.0)"/>
		<xsl:text>, E_MAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSCRX.emax, 10.0)"/>
		<xsl:text>, C_SWITCH = </xsl:text>
		<xsl:value-of select="$cswitchVal"/>
		<xsl:text>, r_cr_fd = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcSCRX.rcrfd, 10.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ESAC1A (ExcIEEEAC1A) -->
	<xsl:template match="cim:ExcIEEEAC1A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.ESAC1A exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.tb, 0.0)"/>
		<xsl:text>, T_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.tc, 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.ka, 400.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.ta, 0.02)"/>
		<xsl:text>, V_AMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.vamax, 9.0)"/>
		<xsl:text>, V_AMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.vamin, -5.43)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.te, 0.8)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.kf, 0.03)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.tf, 1.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.kc, 0.2)"/>
		<xsl:text>, K_D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.kd, 0.48)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.ke, 1.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.ve1, 5.25)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.seve1, 0.03)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.ve2, 7.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.seve2, 0.1)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.vrmax, 6.03)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC1A.vrmin, -5.43)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ESAC2A (ExcIEEEAC2A) -->
	<xsl:template match="cim:ExcIEEEAC2A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.ESAC2A exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.tb, 0.0)"/>
		<xsl:text>, T_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.tc, 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.ka, 400.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.ta, 0.02)"/>
		<xsl:text>, V_AMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.vamax, 9.0)"/>
		<xsl:text>, V_AMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.vamin, -5.43)"/>
		<xsl:text>, K_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.kb, 1.0)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.vrmax, 9.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.vrmin, -5.43)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.te, 0.8)"/>
		<xsl:text>, V_FEMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.vfemax, 4.4)"/>
		<xsl:text>, K_H = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.kh, 0.0)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.kf, 0.03)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.tf, 1.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.kc, 0.2)"/>
		<xsl:text>, K_D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.kd, 0.48)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.ke, 1.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.ve1, 5.25)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.seve1, 0.03)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.ve2, 7.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC2A.seve2, 0.1)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- EXAC1 (ExcAC1A) -->
	<xsl:template match="cim:ExcAC1A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.EXAC1 exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.tb, 0.0)"/>
		<xsl:text>, T_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.tc, 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.ka, 400.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.ta, 0.02)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.vrmax, 9.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.vrmin, -5.43)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.te, 0.8)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.kf, 0.03)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.tf, 1.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.kc, 0.2)"/>
		<xsl:text>, K_D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.kd, 0.48)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.ke, 1.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.ve1, 5.25)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.seve1, 0.03)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.ve2, 7.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC1A.seve2, 0.1)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- EXAC2 (ExcAC2A) -->
	<xsl:template match="cim:ExcAC2A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.EXAC2 exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.tb, 0.0)"/>
		<xsl:text>, T_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.tc, 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.ka, 400.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.ta, 0.02)"/>
		<xsl:text>, V_AMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.vamax, 9.0)"/>
		<xsl:text>, V_AMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.vamin, -5.43)"/>
		<xsl:text>, K_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.kb, 1.0)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.vrmax, 9.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.vrmin, -5.43)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.te, 0.8)"/>
		<xsl:text>, K_L = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.kl, 0.0)"/>
		<xsl:text>, K_H = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.kh, 0.0)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.kf, 0.03)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.tf, 1.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.kc, 0.2)"/>
		<xsl:text>, K_D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.kd, 0.48)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.ke, 1.0)"/>
		<xsl:text>, V_LR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.vlr, 9.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.ve1, 5.25)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.seve1, 0.03)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.ve2, 7.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC2A.seve2, 0.1)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ESDC1A, IEEET1, IEEEX1 (ExcIEEEDC1A) -->
	<xsl:template match="cim:ExcIEEEDC1A">
		<xsl:variable name="model" select="upper-case(gkh:modelName(cim:IdentifiedObject.name))"/>
		<xsl:variable name="openIpslModel" select="if ($model = ('IEEET1', 'IEEEX1', 'ESDC1A')) then $model else 'ESDC1A'"/>
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.</xsl:text>
		<xsl:value-of select="$openIpslModel"/>
		<xsl:text> exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.ka, 40.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.ta, 0.04)"/>
		<xsl:if test="$openIpslModel != 'IEEET1'">
			<xsl:text>, T_B = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.tb, 0.0)"/>
			<xsl:text>, T_C = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.tc, 0.0)"/>
		</xsl:if>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.vrmax, 7.3)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.vrmin, -7.3)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.ke, 1.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.te, 0.8)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.kf, 0.03)"/>
		<xsl:choose>
			<xsl:when test="$openIpslModel = 'ESDC1A'">
				<xsl:text>, T_F1 = </xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>, T_F = </xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.tf, 1.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.efd1, 2.4)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.seefd1, 0.03)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.efd2, 5.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC1A.seefd2, 0.5)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ESDC2A (ExcIEEEDC2A) -->
	<xsl:template match="cim:ExcIEEEDC2A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.ESDC2A exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.ka, 400.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.ta, 0.02)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.tb, 0.0)"/>
		<xsl:text>, T_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.tc, 0.0)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.vrmax, 9.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.vrmin, -5.43)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.ke, 1.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.te, 0.8)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.kf, 0.03)"/>
		<xsl:text>, T_F1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.tf, 1.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.efd1, 5.25)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.seefd1, 0.03)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.efd2, 7.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC2A.seefd2, 0.1)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- IEEET2 (ExcDC2A) -->
	<xsl:template match="cim:ExcDC2A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.IEEET2 exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.02)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.ka, 200.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.ta, 0.001)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.vrmax, 6.08)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.vrmin, -6.08)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.ke, 1.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.te, 0.55)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.kf, 0.06)"/>
		<xsl:text>, T_F1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.tf, 0.3)"/>
		<xsl:text>, T_F2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.tf1, 0.6)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.efd1, 2.85)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.seefd1, 0.3)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.efd2, 3.8)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcDC2A.seefd2, 0.6)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ESST1A (ExcIEEEST1A) -->
	<xsl:template match="cim:ExcIEEEST1A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.ESST1A exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, V_IMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.vimax, 99.0)"/>
		<xsl:text>, V_IMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.vimin, -99.0)"/>
		<xsl:text>, T_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.tc, 0.0)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.tb, 0.0)"/>
		<xsl:text>, T_C1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.tc1, 0.0)"/>
		<xsl:text>, T_B1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.tb1, 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.ka, 400.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.ta, 0.02)"/>
		<xsl:text>, V_AMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.vamax, 9.0)"/>
		<xsl:text>, V_AMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.vamin, -5.43)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.vrmax, 9.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.vrmin, -5.43)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.kc, 0.2)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.kf, 0.03)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.tf, 1.0)"/>
		<xsl:text>, K_LR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.klr, 4.54)"/>
		<xsl:text>, I_LR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST1A.ilr, 4.4)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ESST2A (ExcIEEEST2A) -->
	<xsl:template match="cim:ExcIEEEST2A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.ESST2A exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.01)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.ka, 240.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.ta, 0.01)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.vrmax, 4.5)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.vrmin, -4.5)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.ke, 1.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.te, 0.5)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.kf, 0.05)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.tf, 0.7)"/>
		<xsl:text>, K_P = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.kp, 0.7)"/>
		<xsl:text>, K_I = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.ki, 1.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.kc, 0.03)"/>
		<xsl:text>, EFD_MAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST2A.efdmax, 5.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ESST4B (ExcIEEEST4B) -->
	<xsl:template match="cim:ExcIEEEST4B">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.ESST4B exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.3)"/>
		<xsl:text>, K_PR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.kpr, 2.97)"/>
		<xsl:text>, K_IR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.kir, 2.97)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.vrmax, 1.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.vrmin, -0.87)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.ta, 0.01)"/>
		<xsl:text>, K_PM = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.kpm, 1.0)"/>
		<xsl:text>, K_IM = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.kim, 0.2)"/>
		<xsl:text>, V_MMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.vmmax, 1.0)"/>
		<xsl:text>, V_MMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.vmmin, -0.87)"/>
		<xsl:text>, K_G = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.kg, 0.1)"/>
		<xsl:text>, K_P = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.kp, 6.73)"/>
		<xsl:text>, THETAP = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.thetap, 0.0)"/>
		<xsl:text>, K_I = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.ki, 0.1)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.kc, 0.1)"/>
		<xsl:text>, X_L = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.xl, 0.0)"/>
		<xsl:text>, V_BMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST4B.vbmax, 8.41)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- EXST1 (ExcST1A) -->
	<xsl:template match="cim:ExcST1A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.EXST1 exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.02)"/>
		<xsl:text>, V_IMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.vimax, 0.2)"/>
		<xsl:text>, V_IMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.vimin, 0.0)"/>
		<xsl:text>, T_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.tc, 1.0)"/>
		<xsl:text>, T_B = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.tb, 1.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.ka, 80.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.ta, 0.05)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.vrmax, 8.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.vrmin, -3.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.kc, 0.2)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.kf, 0.1)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcST1A.tf, 1.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- AC7B (ExcIEEEAC7B) -->
	<xsl:template match="cim:ExcIEEEAC7B">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.AC7B exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, K_PR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kpr, 0.0)"/>
		<xsl:text>, K_IR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kir, 0.0)"/>
		<xsl:text>, K_DR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kdr, 0.0)"/>
		<xsl:text>, T_DR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.tdr, 0.0)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.vrmax, 0.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.vrmin, 0.0)"/>
		<xsl:text>, K_PA = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kpa, 0.0)"/>
		<xsl:text>, K_IA = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kia, 0.0)"/>
		<xsl:text>, VA_MAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.vamax, 0.0)"/>
		<xsl:text>, VA_MIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.vamin, 0.0)"/>
		<xsl:text>, K_P = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kp, 0.0)"/>
		<xsl:text>, K_L = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kl, 0.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.te, 0.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kc, 0.0)"/>
		<xsl:text>, K_D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kd, 0.0)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.ke, 0.0)"/>
		<xsl:text>, K_F1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kf1, 0.0)"/>
		<xsl:text>, K_F2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kf2, 0.0)"/>
		<xsl:text>, K_F3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.kf3, 0.0)"/>
		<xsl:text>, T_F3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.tf, 0.0)"/>
		<xsl:text>, VE_MIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.vemin, 0.0)"/>
		<xsl:text>, VFE_MAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.vfemax, 0.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.ve1, 0.0)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.seve1, 0.0)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.ve2, 0.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEAC7B.seve2, 0.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- AC8B (ExcAC8B) -->
	<xsl:template match="cim:ExcAC8B">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.AC8B exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.0)"/>
		<xsl:text>, K_PR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.kpr, 0.0)"/>
		<xsl:text>, K_IR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.kir, 0.0)"/>
		<xsl:text>, K_DR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.kdr, 0.0)"/>
		<xsl:text>, T_DR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.tdr, 0.0)"/>
		<xsl:text>, VPID_MAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.vpidmax, 0.0)"/>
		<xsl:text>, VPID_MIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.vpidmin, 0.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.ka, 0.0)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.ta, 0.0)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.vrmax, 0.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.vrmin, 0.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.te, 0.0)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.kc, 0.0)"/>
		<xsl:text>, K_D = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.kd, 0.0)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.ke, 0.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.ve1, 0.0)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.seve1, 0.0)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.ve2, 0.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.seve2, 0.0)"/>
		<xsl:text>, VFE_MAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.vfemax, 0.0)"/>
		<xsl:text>, VE_MIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcAC8B.vemin, 0.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- DC4B (ExcIEEEDC4B) -->
	<xsl:template match="cim:ExcIEEEDC4B">
		<xsl:variable name="uelVal" select="if (lower-case(normalize-space(cim:ExcIEEEDC4B.uelin)) = 'false') then 'false' else 'true'"/>
		<xsl:variable name="oelVal" select="if (lower-case(normalize-space(cim:ExcIEEEDC4B.oelin)) = 'false') then 'false' else 'true'"/>
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.DC4B exciter(UEL = </xsl:text>
		<xsl:value-of select="$uelVal"/>
		<xsl:text>, OEL = </xsl:text>
		<xsl:value-of select="$oelVal"/>
		<xsl:text>, T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.004)"/>
		<xsl:text>, K_PR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.kp, 13.0)"/>
		<xsl:text>, K_IR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.ki, 4.0)"/>
		<xsl:text>, K_DR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.kd, 6.0)"/>
		<xsl:text>, T_DR = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.td, 0.03)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.vrmax, 10.8)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.vrmin, -7.0)"/>
		<xsl:text>, K_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.ka, 10.8)"/>
		<xsl:text>, T_A = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.ta, 0.01)"/>
		<xsl:text>, K_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.ke, 1.0)"/>
		<xsl:text>, T_E = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.te, 0.8)"/>
		<xsl:text>, K_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.kf, 0.03)"/>
		<xsl:text>, T_F = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.tf, 1.0)"/>
		<xsl:text>, E_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.efd1, 2.4)"/>
		<xsl:text>, S_EE_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.seefd1, 0.03)"/>
		<xsl:text>, E_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.efd2, 5.0)"/>
		<xsl:text>, S_EE_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEDC4B.seefd2, 0.5)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ST5B (ExcIEEEST5B) -->
	<xsl:template match="cim:ExcIEEEST5B">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.ST5B exciter(T_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(gkh:vcompTr(@rdf:ID), 0.025)"/>
		<xsl:text>, T_C1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tc1, 0.1)"/>
		<xsl:text>, T_B1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tb1, 0.2)"/>
		<xsl:text>, T_C2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tc2, 1.0)"/>
		<xsl:text>, T_B2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tb2, 1.0)"/>
		<xsl:text>, K_R = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.kr, 1.0)"/>
		<xsl:text>, V_RMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.vrmax, 10.0)"/>
		<xsl:text>, V_RMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.vrmin, -10.0)"/>
		<xsl:text>, T_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.t1, 0.58)"/>
		<xsl:text>, K_C = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.kc, 0.3)"/>
		<xsl:text>, T_UC1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tuc1, 1.0)"/>
		<xsl:text>, T_UB1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tub1, 1.0)"/>
		<xsl:text>, T_UC2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tuc2, 1.0)"/>
		<xsl:text>, T_UB2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tub2, 1.0)"/>
		<xsl:text>, T_OC1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.toc1, 1.0)"/>
		<xsl:text>, T_OB1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tob1, 1.0)"/>
		<xsl:text>, T_OC2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.toc2, 1.0)"/>
		<xsl:text>, T_OB2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:ExcIEEEST5B.tob2, 1.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
	</xsl:template>

	<!-- ExcitationSystemUserDefined: EXBAS or ConstantExcitation fallback -->
	<xsl:template match="cim:ExcitationSystemUserDefined">
		<xsl:variable name="id" select="@rdf:ID"/>
		<xsl:variable name="model" select="upper-case(gkh:modelName(cim:IdentifiedObject.name))"/>
		<xsl:choose>
			<xsl:when test="$model = 'EXBAS'">
				<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.ES.EXBAS exciter(T_R = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 1, '0.0')"/>
				<xsl:text>, K_PR = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 2, '140.0')"/>
				<xsl:text>, K_IR = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 3, '20.0')"/>
				<xsl:text>, K_A = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 4, '7.0')"/>
				<xsl:text>, T_A = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 5, '0.0')"/>
				<xsl:text>, T_B = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 6, '0.03')"/>
				<xsl:text>, T_C = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 7, '0.214')"/>
				<xsl:text>, V_RMAX = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 8, '12.546')"/>
				<xsl:text>, V_RMIN = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 9, '-11.282')"/>
				<xsl:text>, K_F = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 10, '0.0')"/>
				<xsl:text>, T_F = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 11, '1.0')"/>
				<xsl:text>, T_F1 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 12, '0.0')"/>
				<xsl:text>, T_F2 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 13, '0.0')"/>
				<xsl:text>, K_E = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 14, '1.0')"/>
				<xsl:text>, T_E = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 15, '4.5')"/>
				<xsl:text>, K_C = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 16, '0.254')"/>
				<xsl:text>, K_D = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 17, '0.463')"/>
				<xsl:text>, E_1 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 18, '2.925')"/>
				<xsl:text>, S_EE_1 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 19, '0.53')"/>
				<xsl:text>, E_2 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 20, '3.9')"/>
				<xsl:text>, S_EE_2 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 21, '0.67')"/>
				<xsl:text>) annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>  // Unmapped user-defined exciter: </xsl:text>
				<xsl:value-of select="cim:IdentifiedObject.name"/>
				<xsl:text>&#10;  OpenIPSL.Electrical.Controls.PSSE.ES.ConstantExcitation exciter annotation(Placement(transformation(extent = {{-16, -20}, {4, 0}})));&#10;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
