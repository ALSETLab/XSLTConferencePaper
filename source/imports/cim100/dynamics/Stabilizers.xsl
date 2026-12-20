<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="2.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:cim="http://iec.ch/TC57/CIM100#"
	xmlns:gkh="https://gkhsoftware.github.io/g#"
	xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	exclude-result-prefixes="xs cim gkh rdf">

	<xsl:output method="text" indent="no"/>

	<!-- PSS2A and PSS2B (PssIEEE2B) -->
	<xsl:template match="cim:PssIEEE2B">
		<xsl:variable name="model" select="upper-case(gkh:modelName(cim:IdentifiedObject.name))"/>
		<xsl:variable name="is2A" select="$model = 'PSS2A'"/>
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.PSS.</xsl:text>
		<xsl:value-of select="if ($is2A) then 'PSS2A' else 'PSS2B'"/>
		<xsl:text> stabilizer(M = </xsl:text>
		<xsl:value-of select="if (exists(cim:PssIEEE2B.m)) then normalize-space(cim:PssIEEE2B.m) else '5'"/>
		<xsl:text>, N = </xsl:text>
		<xsl:value-of select="if (exists(cim:PssIEEE2B.n)) then normalize-space(cim:PssIEEE2B.n) else '1'"/>
		<xsl:text>, T_w1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.tw1, 10.0)"/>
		<xsl:text>, T_w2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.tw2, 10.0)"/>
		<xsl:text>, T_6 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t6, 0.0)"/>
		<xsl:text>, T_w3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.tw3, 10.0)"/>
		<xsl:text>, T_w4 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.tw4, 0.0)"/>
		<xsl:text>, T_7 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t7, 10.0)"/>
		<xsl:text>, K_S2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.ks2, 0.99)"/>
		<xsl:text>, K_S3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.ks3, 1.0)"/>
		<xsl:text>, T_8 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t8, 0.5)"/>
		<xsl:text>, T_9 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t9, 0.1)"/>
		<xsl:text>, K_S1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.ks1, 20.0)"/>
		<xsl:text>, T_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t1, 0.15)"/>
		<xsl:text>, T_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t2, 0.025)"/>
		<xsl:text>, T_3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t3, 0.15)"/>
		<xsl:text>, T_4 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t4, 0.025)"/>
		<xsl:if test="not($is2A)">
			<xsl:text>, T_10 = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t10, 0.0)"/>
			<xsl:text>, T_11 = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.t11, 0.033)"/>
			<xsl:text>, V_S1MAX = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.vsi1max, 0.08)"/>
			<xsl:text>, V_S1MIN = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.vsi1min, -0.08)"/>
			<xsl:text>, V_S2MAX = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.vsi2max, 1.25)"/>
			<xsl:text>, V_S2MIN = </xsl:text>
			<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.vsi2min, -1.25)"/>
		</xsl:if>
		<xsl:text>, V_STMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.vstmax, 0.1)"/>
		<xsl:text>, V_STMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssIEEE2B.vstmin, -0.1)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-70, -10}, {-50, 10}})));&#10;</xsl:text>
	</xsl:template>

	<!-- IEEEST (Pss1A) -->
	<xsl:template match="cim:Pss1A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.PSS.IEEEST stabilizer(A_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.a1, 0.0)"/>
		<xsl:text>, A_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.a2, 0.0)"/>
		<xsl:text>, A_3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.a3, 0.0)"/>
		<xsl:text>, A_4 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.a4, 0.0)"/>
		<xsl:text>, A_5 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.a5, 0.0)"/>
		<xsl:text>, A_6 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.a6, 0.0)"/>
		<xsl:text>, T_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.t1, 0.0)"/>
		<xsl:text>, T_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.t2, 0.0)"/>
		<xsl:text>, T_3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.t3, 0.0)"/>
		<xsl:text>, T_4 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.t4, 0.0)"/>
		<xsl:text>, T_5 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.t5, 1.65)"/>
		<xsl:text>, T_6 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.t6, 1.65)"/>
		<xsl:text>, K_S = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.ks, 6.2)"/>
		<xsl:text>, L_SMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.vrmax, 0.26)"/>
		<xsl:text>, L_SMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.vrmin, -0.1)"/>
		<xsl:text>, V_CU = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.vcu, 999.0)"/>
		<xsl:text>, V_CL = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss1A.vcl, -999.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-70, -10}, {-50, 10}})));&#10;</xsl:text>
	</xsl:template>

	<!-- IEE2ST (Pss2ST) -->
	<xsl:template match="cim:Pss2ST">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.PSS.IEE2ST stabilizer(K_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.k1, 1.0)"/>
		<xsl:text>, K_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.k2, 1.0)"/>
		<xsl:text>, T_1 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t1, 0.005)"/>
		<xsl:text>, T_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t2, 0.005)"/>
		<xsl:text>, T_3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t3, 10.0)"/>
		<xsl:text>, T_4 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t4, 10.0)"/>
		<xsl:text>, T_5 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t5, 0.16)"/>
		<xsl:text>, T_6 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t6, 0.02)"/>
		<xsl:text>, T_7 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t7, 0.16)"/>
		<xsl:text>, T_8 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t8, 0.02)"/>
		<xsl:text>, T_9 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t9, 0.16)"/>
		<xsl:text>, T_10 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.t10, 0.02)"/>
		<xsl:text>, L_SMAX = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.lsmax, 0.1)"/>
		<xsl:text>, L_SMIN = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.lsmin, -0.1)"/>
		<xsl:text>, V_CU = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.vcu, 0.0)"/>
		<xsl:text>, V_CL = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:Pss2ST.vcl, 0.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-70, -10}, {-50, 10}})));&#10;</xsl:text>
	</xsl:template>

	<!-- STAB2A (PssSTAB2A) -->
	<xsl:template match="cim:PssSTAB2A">
		<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.PSS.STAB2A stabilizer(K_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.k2, 1.0)"/>
		<xsl:text>, T_2 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.t2, 1.0)"/>
		<xsl:text>, K_3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.k3, 1.0)"/>
		<xsl:text>, T_3 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.t3, 1.0)"/>
		<xsl:text>, K_4 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.k4, 1.0)"/>
		<xsl:text>, K_5 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.k5, 1.0)"/>
		<xsl:text>, T_5 = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.t5, 1.0)"/>
		<xsl:text>, H_LIM = </xsl:text>
		<xsl:value-of select="gkh:fmt(cim:PssSTAB2A.hlim, 5.0)"/>
		<xsl:text>) annotation(Placement(transformation(extent = {{-70, -10}, {-50, 10}})));&#10;</xsl:text>
	</xsl:template>

	<!-- PowerSystemStabilizerUserDefined: STAB3 or DisabledPSS fallback -->
	<xsl:template match="cim:PowerSystemStabilizerUserDefined">
		<xsl:variable name="id" select="@rdf:ID"/>
		<xsl:variable name="model" select="upper-case(gkh:modelName(cim:IdentifiedObject.name))"/>
		<xsl:choose>
			<xsl:when test="$model = 'STAB3'">
				<xsl:text>  OpenIPSL.Electrical.Controls.PSSE.PSS.STAB3 stabilizer(T_t = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 1, '1.0')"/>
				<xsl:text>, T_X1 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 2, '1.0')"/>
				<xsl:text>, T_X2 = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 3, '1.0')"/>
				<xsl:text>, K_X = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 4, '1.0')"/>
				<xsl:text>, V_LIM = </xsl:text>
				<xsl:value-of select="gkh:ppdValue($id, 5, '5.0')"/>
				<xsl:text>) annotation(Placement(transformation(extent = {{-70, -10}, {-50, 10}})));&#10;</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>  // Unmapped user-defined stabilizer: </xsl:text>
				<xsl:value-of select="cim:IdentifiedObject.name"/>
				<xsl:text>&#10;  OpenIPSL.Electrical.Controls.PSSE.PSS.DisabledPSS stabilizer annotation(Placement(transformation(extent = {{-70, -10}, {-50, 10}})));&#10;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
