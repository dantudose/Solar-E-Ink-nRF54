<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.7.0">
<drawing>
<settings>
<setting alwaysvectorfont="no"/>
<setting keepoldvectorfont="yes"/>
<setting verticaltext="up"/>
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="no" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="no" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="no" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="no" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="no" active="no"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="no" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="no" active="no"/>
<layer number="26" name="bNames" color="7" fill="1" visible="no" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="no" active="no"/>
<layer number="28" name="bValues" color="7" fill="1" visible="no" active="no"/>
<layer number="29" name="tStop" color="7" fill="3" visible="no" active="no"/>
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="no"/>
<layer number="31" name="tCream" color="7" fill="4" visible="no" active="no"/>
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="no"/>
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="no"/>
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="no"/>
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="no"/>
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="no"/>
<layer number="37" name="tTest" color="7" fill="1" visible="no" active="no"/>
<layer number="38" name="bTest" color="7" fill="1" visible="no" active="no"/>
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="no"/>
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="no"/>
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="no"/>
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="no"/>
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="no"/>
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="no"/>
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="no"/>
<layer number="46" name="Milling" color="3" fill="1" visible="no" active="no"/>
<layer number="47" name="Measures" color="7" fill="1" visible="no" active="no"/>
<layer number="48" name="Document" color="7" fill="1" visible="no" active="no"/>
<layer number="49" name="Reference" color="7" fill="1" visible="no" active="no"/>
<layer number="51" name="tDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N" xrefpart="/%S.%C%R">
<libraries>
<library name="solar_eink">
<packages>
<package name="R0402">
<description>Converted from KiCad footprint Resistor_SMD:R_0402_1005Metric</description>
<smd name="1" x="-0.51" y="0" dx="0.54" dy="0.64" layer="1" roundness="50"/>
<smd name="2" x="0.51" y="0" dx="0.54" dy="0.64" layer="1" roundness="50"/>
<wire x1="-0.1536" y1="0.38" x2="0.1536" y2="0.38" width="0.127" layer="21"/>
<wire x1="-0.1536" y1="-0.38" x2="0.1536" y2="-0.38" width="0.127" layer="21"/>
<wire x1="-0.525" y1="0.27" x2="0.525" y2="0.27" width="0.127" layer="51"/>
<wire x1="0.525" y1="0.27" x2="0.525" y2="-0.27" width="0.127" layer="51"/>
<wire x1="0.525" y1="-0.27" x2="-0.525" y2="-0.27" width="0.127" layer="51"/>
<wire x1="-0.525" y1="-0.27" x2="-0.525" y2="0.27" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="R0805">
<description>Converted from KiCad footprint Resistor_SMD:R_0805_2012Metric</description>
<smd name="1" x="-0.9125" y="0" dx="1.025" dy="1.4" layer="1" roundness="49"/>
<smd name="2" x="0.9125" y="0" dx="1.025" dy="1.4" layer="1" roundness="49"/>
<wire x1="-0.2271" y1="0.735" x2="0.2271" y2="0.735" width="0.127" layer="21"/>
<wire x1="-0.2271" y1="-0.735" x2="0.2271" y2="-0.735" width="0.127" layer="21"/>
<wire x1="-1" y1="0.625" x2="1" y2="0.625" width="0.127" layer="51"/>
<wire x1="1" y1="0.625" x2="1" y2="-0.625" width="0.127" layer="51"/>
<wire x1="1" y1="-0.625" x2="-1" y2="-0.625" width="0.127" layer="51"/>
<wire x1="-1" y1="-0.625" x2="-1" y2="0.625" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="C0402">
<description>Converted from KiCad footprint Capacitor_SMD:C_0402_1005Metric</description>
<smd name="1" x="-0.48" y="0" dx="0.56" dy="0.62" layer="1" roundness="50"/>
<smd name="2" x="0.48" y="0" dx="0.56" dy="0.62" layer="1" roundness="50"/>
<wire x1="-0.1078" y1="0.36" x2="0.1078" y2="0.36" width="0.127" layer="21"/>
<wire x1="-0.1078" y1="-0.36" x2="0.1078" y2="-0.36" width="0.127" layer="21"/>
<wire x1="-0.5" y1="0.25" x2="0.5" y2="0.25" width="0.127" layer="51"/>
<wire x1="0.5" y1="0.25" x2="0.5" y2="-0.25" width="0.127" layer="51"/>
<wire x1="0.5" y1="-0.25" x2="-0.5" y2="-0.25" width="0.127" layer="51"/>
<wire x1="-0.5" y1="-0.25" x2="-0.5" y2="0.25" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="C0603">
<description>Converted from KiCad footprint Capacitor_SMD:C_0603_1608Metric</description>
<smd name="1" x="-0.775" y="0" dx="0.9" dy="0.95" layer="1" roundness="50"/>
<smd name="2" x="0.775" y="0" dx="0.9" dy="0.95" layer="1" roundness="50"/>
<wire x1="-0.1406" y1="0.51" x2="0.1406" y2="0.51" width="0.127" layer="21"/>
<wire x1="-0.1406" y1="-0.51" x2="0.1406" y2="-0.51" width="0.127" layer="21"/>
<wire x1="-0.8" y1="0.4" x2="0.8" y2="0.4" width="0.127" layer="51"/>
<wire x1="0.8" y1="0.4" x2="0.8" y2="-0.4" width="0.127" layer="51"/>
<wire x1="0.8" y1="-0.4" x2="-0.8" y2="-0.4" width="0.127" layer="51"/>
<wire x1="-0.8" y1="-0.4" x2="-0.8" y2="0.4" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="C0805">
<description>Converted from KiCad footprint Capacitor_SMD:C_0805_2012Metric</description>
<smd name="1" x="-0.95" y="0" dx="1" dy="1.45" layer="1" roundness="50"/>
<smd name="2" x="0.95" y="0" dx="1" dy="1.45" layer="1" roundness="50"/>
<wire x1="-0.2613" y1="0.735" x2="0.2613" y2="0.735" width="0.127" layer="21"/>
<wire x1="-0.2613" y1="-0.735" x2="0.2613" y2="-0.735" width="0.127" layer="21"/>
<wire x1="-1" y1="0.625" x2="1" y2="0.625" width="0.127" layer="51"/>
<wire x1="1" y1="0.625" x2="1" y2="-0.625" width="0.127" layer="51"/>
<wire x1="1" y1="-0.625" x2="-1" y2="-0.625" width="0.127" layer="51"/>
<wire x1="-1" y1="-0.625" x2="-1" y2="0.625" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="C0201">
<description>Capacitor 0201, land pattern of the Nordic nRF54L15-QFAA reference layout v0.8 (CAPC0603X03L / INDC0603X03L): two 0.27 x 0.30 mm lands, 0.57 mm centre to centre. Used for the radio matching network, which Nordic asks to copy exactly.</description>
<smd name="1" x="-0.285" y="0" dx="0.27" dy="0.3" layer="1"/>
<smd name="2" x="0.285" y="0" dx="0.27" dy="0.3" layer="1"/>
<wire x1="-0.3" y1="0.15" x2="0.3" y2="0.15" width="0.05" layer="51"/>
<wire x1="0.3" y1="0.15" x2="0.3" y2="-0.15" width="0.05" layer="51"/>
<wire x1="0.3" y1="-0.15" x2="-0.3" y2="-0.15" width="0.05" layer="51"/>
<wire x1="-0.3" y1="-0.15" x2="-0.3" y2="0.15" width="0.05" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="C1206">
<description>Converted from KiCad footprint Capacitor_SMD:C_1206_3216Metric</description>
<smd name="1" x="-1.475" y="0" dx="1.15" dy="1.8" layer="1" roundness="43"/>
<smd name="2" x="1.475" y="0" dx="1.15" dy="1.8" layer="1" roundness="43"/>
<wire x1="-0.7113" y1="0.91" x2="0.7113" y2="0.91" width="0.127" layer="21"/>
<wire x1="-0.7113" y1="-0.91" x2="0.7113" y2="-0.91" width="0.127" layer="21"/>
<wire x1="-1.6" y1="0.8" x2="1.6" y2="0.8" width="0.127" layer="51"/>
<wire x1="1.6" y1="0.8" x2="1.6" y2="-0.8" width="0.127" layer="51"/>
<wire x1="1.6" y1="-0.8" x2="-1.6" y2="-0.8" width="0.127" layer="51"/>
<wire x1="-1.6" y1="-0.8" x2="-1.6" y2="0.8" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="L0402">
<description>Converted from KiCad footprint Inductor_SMD:L_0402_1005Metric</description>
<smd name="1" x="-0.485" y="0" dx="0.59" dy="0.64" layer="1" roundness="50"/>
<smd name="2" x="0.485" y="0" dx="0.59" dy="0.64" layer="1" roundness="50"/>
<wire x1="-0.5" y1="0.25" x2="0.5" y2="0.25" width="0.127" layer="51"/>
<wire x1="0.5" y1="0.25" x2="0.5" y2="-0.25" width="0.127" layer="51"/>
<wire x1="0.5" y1="-0.25" x2="-0.5" y2="-0.25" width="0.127" layer="51"/>
<wire x1="-0.5" y1="-0.25" x2="-0.5" y2="0.25" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="L0603">
<description>Converted from KiCad footprint Inductor_SMD:L_0603_1608Metric</description>
<smd name="1" x="-0.7875" y="0" dx="0.875" dy="0.95" layer="1" roundness="50"/>
<smd name="2" x="0.7875" y="0" dx="0.875" dy="0.95" layer="1" roundness="50"/>
<wire x1="-0.1628" y1="0.51" x2="0.1628" y2="0.51" width="0.127" layer="21"/>
<wire x1="-0.1628" y1="-0.51" x2="0.1628" y2="-0.51" width="0.127" layer="21"/>
<wire x1="-0.8" y1="0.4" x2="0.8" y2="0.4" width="0.127" layer="51"/>
<wire x1="0.8" y1="0.4" x2="0.8" y2="-0.4" width="0.127" layer="51"/>
<wire x1="0.8" y1="-0.4" x2="-0.8" y2="-0.4" width="0.127" layer="51"/>
<wire x1="-0.8" y1="-0.4" x2="-0.8" y2="0.4" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="L_FNR3015S">
<description>Converted from KiCad footprint Inductor_SMD:L_Changjiang_FNR3015S</description>
<smd name="1" x="-1.15" y="0" dx="0.8" dy="2.7" layer="1" roundness="50"/>
<smd name="2" x="1.15" y="0" dx="0.8" dy="2.7" layer="1" roundness="50"/>
<wire x1="-1.61" y1="1.61" x2="1.61" y2="1.61" width="0.127" layer="21"/>
<wire x1="1.61" y1="-1.61" x2="-1.61" y2="-1.61" width="0.127" layer="21"/>
<wire x1="-1.5" y1="1.5" x2="1.5" y2="1.5" width="0.127" layer="51"/>
<wire x1="1.5" y1="1.5" x2="1.5" y2="-1.5" width="0.127" layer="51"/>
<wire x1="1.5" y1="-1.5" x2="-1.5" y2="-1.5" width="0.127" layer="51"/>
<wire x1="-1.5" y1="-1.5" x2="-1.5" y2="1.5" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="L_NR40XX">
<description>Converted from KiCad footprint Inductor_SMD:L_Taiyo-Yuden_NR-40xx</description>
<smd name="1" x="-1.4" y="0" dx="1.2" dy="3.7" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.2" dy="3.7" layer="1"/>
<wire x1="-2" y1="2.1" x2="2" y2="2.1" width="0.127" layer="21"/>
<wire x1="-2" y1="-2.1" x2="2" y2="-2.1" width="0.127" layer="21"/>
<wire x1="-2" y1="1.25" x2="-1.25" y2="2" width="0.127" layer="51"/>
<wire x1="-2" y1="-1.25" x2="-2" y2="1.25" width="0.127" layer="51"/>
<wire x1="-2" y1="-1.25" x2="-1.25" y2="-2" width="0.127" layer="51"/>
<wire x1="-1.25" y1="2" x2="1.25" y2="2" width="0.127" layer="51"/>
<wire x1="-1.25" y1="-2" x2="1.25" y2="-2" width="0.127" layer="51"/>
<wire x1="2" y1="1.25" x2="1.25" y2="2" width="0.127" layer="51"/>
<wire x1="2" y1="1.25" x2="2" y2="-1.25" width="0.127" layer="51"/>
<wire x1="2" y1="-1.25" x2="1.25" y2="-2" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="IND-SMD_L2.5-W2.0">
<text x="0" y="4" size="1" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-4" size="1" layer="27" align="center">&gt;VALUE</text>
<wire x1="-0.2" y1="-1.02" x2="0.2" y2="-1.02" width="0.25" layer="21"/>
<wire x1="0.2" y1="1.02" x2="-0.2" y2="1.02" width="0.25" layer="21"/>
<circle x="-1.22" y="-0.97" radius="0.03" width="0.06" layer="51"/>
<text x="0" y="0" size="1" layer="51" align="center">&gt;NAME</text>
<smd name="1" x="1.03" y="0" dx="1.2" dy="2.2" layer="1"/>
<smd name="2" x="-1.03" y="0" dx="1.2" dy="2.2" layer="1"/>
</package>
<package name="FUSE0603">
<description>Converted from KiCad footprint Fuse:Fuse_0603_1608Metric</description>
<smd name="1" x="-0.7875" y="0" dx="0.875" dy="0.95" layer="1" roundness="50"/>
<smd name="2" x="0.7875" y="0" dx="0.875" dy="0.95" layer="1" roundness="50"/>
<wire x1="-0.1628" y1="0.51" x2="0.1628" y2="0.51" width="0.127" layer="21"/>
<wire x1="-0.1628" y1="-0.51" x2="0.1628" y2="-0.51" width="0.127" layer="21"/>
<wire x1="-0.8" y1="0.4" x2="0.8" y2="0.4" width="0.127" layer="51"/>
<wire x1="0.8" y1="0.4" x2="0.8" y2="-0.4" width="0.127" layer="51"/>
<wire x1="0.8" y1="-0.4" x2="-0.8" y2="-0.4" width="0.127" layer="51"/>
<wire x1="-0.8" y1="-0.4" x2="-0.8" y2="0.4" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SOD-123">
<description>Converted from KiCad footprint Diode_SMD:D_SOD-123</description>
<smd name="1" x="-1.65" y="0" dx="0.9" dy="1.2" layer="1" roundness="50"/>
<smd name="2" x="1.65" y="0" dx="0.9" dy="1.2" layer="1" roundness="50"/>
<wire x1="-2.36" y1="1" x2="-2.36" y2="-1" width="0.127" layer="21"/>
<wire x1="-2.36" y1="1" x2="1.65" y2="1" width="0.127" layer="21"/>
<wire x1="-2.36" y1="-1" x2="1.65" y2="-1" width="0.127" layer="21"/>
<wire x1="-1.4" y1="0.9" x2="1.4" y2="0.9" width="0.127" layer="51"/>
<wire x1="-1.4" y1="-0.9" x2="-1.4" y2="0.9" width="0.127" layer="51"/>
<wire x1="-0.75" y1="0" x2="-0.35" y2="0" width="0.127" layer="51"/>
<wire x1="-0.35" y1="0" x2="-0.35" y2="0.55" width="0.127" layer="51"/>
<wire x1="-0.35" y1="0" x2="-0.35" y2="-0.55" width="0.127" layer="51"/>
<wire x1="-0.35" y1="0" x2="0.25" y2="0.4" width="0.127" layer="51"/>
<wire x1="0.25" y1="0.4" x2="0.25" y2="-0.4" width="0.127" layer="51"/>
<wire x1="0.25" y1="0" x2="0.75" y2="0" width="0.127" layer="51"/>
<wire x1="0.25" y1="-0.4" x2="-0.35" y2="0" width="0.127" layer="51"/>
<wire x1="1.4" y1="0.9" x2="1.4" y2="-0.9" width="0.127" layer="51"/>
<wire x1="1.4" y1="-0.9" x2="-1.4" y2="-0.9" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SOD-123F">
<description>Converted from KiCad footprint Diode_SMD:D_SOD-123F</description>
<smd name="1" x="-1.4" y="0" dx="1.1" dy="1.1" layer="1" roundness="45"/>
<smd name="2" x="1.4" y="0" dx="1.1" dy="1.1" layer="1" roundness="45"/>
<wire x1="-2.21" y1="1" x2="-2.21" y2="-1" width="0.127" layer="21"/>
<wire x1="-2.21" y1="1" x2="1.65" y2="1" width="0.127" layer="21"/>
<wire x1="-2.21" y1="-1" x2="1.65" y2="-1" width="0.127" layer="21"/>
<wire x1="-1.4" y1="0.9" x2="1.4" y2="0.9" width="0.127" layer="51"/>
<wire x1="-1.4" y1="-0.9" x2="-1.4" y2="0.9" width="0.127" layer="51"/>
<wire x1="-0.75" y1="0" x2="-0.35" y2="0" width="0.127" layer="51"/>
<wire x1="-0.35" y1="0" x2="-0.35" y2="0.55" width="0.127" layer="51"/>
<wire x1="-0.35" y1="0" x2="-0.35" y2="-0.55" width="0.127" layer="51"/>
<wire x1="-0.35" y1="0" x2="0.25" y2="0.4" width="0.127" layer="51"/>
<wire x1="0.25" y1="0.4" x2="0.25" y2="-0.4" width="0.127" layer="51"/>
<wire x1="0.25" y1="0" x2="0.75" y2="0" width="0.127" layer="51"/>
<wire x1="0.25" y1="-0.4" x2="-0.35" y2="0" width="0.127" layer="51"/>
<wire x1="1.4" y1="0.9" x2="1.4" y2="-0.9" width="0.127" layer="51"/>
<wire x1="1.4" y1="-0.9" x2="-1.4" y2="-0.9" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SOD-323">
<description>Converted from KiCad footprint Diode_SMD:D_SOD-323</description>
<smd name="1" x="-1.05" y="0" dx="0.6" dy="0.45" layer="1" roundness="50"/>
<smd name="2" x="1.05" y="0" dx="0.6" dy="0.45" layer="1" roundness="50"/>
<wire x1="-1.61" y1="0.85" x2="-1.61" y2="-0.85" width="0.127" layer="21"/>
<wire x1="-1.61" y1="0.85" x2="1.05" y2="0.85" width="0.127" layer="21"/>
<wire x1="-1.61" y1="-0.85" x2="1.05" y2="-0.85" width="0.127" layer="21"/>
<wire x1="-0.9" y1="0.7" x2="0.9" y2="0.7" width="0.127" layer="51"/>
<wire x1="-0.9" y1="-0.7" x2="-0.9" y2="0.7" width="0.127" layer="51"/>
<wire x1="-0.3" y1="0.35" x2="-0.3" y2="-0.35" width="0.127" layer="51"/>
<wire x1="-0.3" y1="0" x2="-0.5" y2="0" width="0.127" layer="51"/>
<wire x1="-0.3" y1="0" x2="0.2" y2="0.35" width="0.127" layer="51"/>
<wire x1="0.2" y1="0.35" x2="0.2" y2="-0.35" width="0.127" layer="51"/>
<wire x1="0.2" y1="0" x2="0.45" y2="0" width="0.127" layer="51"/>
<wire x1="0.2" y1="-0.35" x2="-0.3" y2="0" width="0.127" layer="51"/>
<wire x1="0.9" y1="0.7" x2="0.9" y2="-0.7" width="0.127" layer="51"/>
<wire x1="0.9" y1="-0.7" x2="-0.9" y2="-0.7" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SOT-23">
<description>Converted from KiCad footprint Package_TO_SOT_SMD:SOT-23</description>
<smd name="1" x="-0.9375" y="0.95" dx="1.475" dy="0.6" layer="1" roundness="50"/>
<smd name="2" x="-0.9375" y="-0.95" dx="1.475" dy="0.6" layer="1" roundness="50"/>
<smd name="3" x="0.9375" y="0" dx="1.475" dy="0.6" layer="1" roundness="50"/>
<wire x1="-0.76" y1="1.56" x2="0.76" y2="1.56" width="0.127" layer="21"/>
<wire x1="-0.76" y1="1.51" x2="-0.76" y2="1.56" width="0.127" layer="21"/>
<wire x1="-0.76" y1="-0.39" x2="-0.76" y2="0.39" width="0.127" layer="21"/>
<wire x1="-0.76" y1="-1.56" x2="-0.76" y2="-1.51" width="0.127" layer="21"/>
<wire x1="0.76" y1="1.56" x2="0.76" y2="0.56" width="0.127" layer="21"/>
<wire x1="0.76" y1="-0.56" x2="0.76" y2="-1.56" width="0.127" layer="21"/>
<wire x1="0.76" y1="-1.56" x2="-0.76" y2="-1.56" width="0.127" layer="21"/>
<text x="0" y="1.55" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.55" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SOT-323">
<description>Converted from KiCad footprint Package_TO_SOT_SMD:SOT-323_SC-70</description>
<smd name="1" x="-0.8875" y="0.65" dx="0.925" dy="0.45" layer="1" roundness="50"/>
<smd name="2" x="-0.8875" y="-0.65" dx="0.925" dy="0.45" layer="1" roundness="50"/>
<smd name="3" x="0.8875" y="0" dx="0.925" dy="0.45" layer="1" roundness="50"/>
<wire x1="-0.735" y1="1.135" x2="0.735" y2="1.135" width="0.127" layer="21"/>
<wire x1="-0.735" y1="-0.165" x2="-0.735" y2="0.165" width="0.127" layer="21"/>
<wire x1="0.735" y1="1.135" x2="0.735" y2="0.485" width="0.127" layer="21"/>
<wire x1="0.735" y1="-0.485" x2="0.735" y2="-1.135" width="0.127" layer="21"/>
<wire x1="0.735" y1="-1.135" x2="-0.735" y2="-1.135" width="0.127" layer="21"/>
<text x="0" y="1.25" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.25" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SW_TS-1088">
<description>Converted from KiCad footprint Button_Switch_SMD:SW_SPST_TS-1088-xR020</description>
<smd name="1" x="-2.225" y="0" dx="1.05" dy="2" layer="1" roundness="48"/>
<smd name="2" x="2.225" y="0" dx="1.05" dy="2" layer="1" roundness="48"/>
<wire x1="-2.1" y1="1.65" x2="2.1" y2="1.65" width="0.127" layer="21"/>
<wire x1="-2.1" y1="1.26" x2="-2.1" y2="1.65" width="0.127" layer="21"/>
<wire x1="-2.1" y1="-1.26" x2="-2.1" y2="-1.65" width="0.127" layer="21"/>
<wire x1="-2.1" y1="-1.65" x2="2.1" y2="-1.65" width="0.127" layer="21"/>
<wire x1="2.1" y1="1.65" x2="2.1" y2="1.26" width="0.127" layer="21"/>
<wire x1="2.1" y1="-1.65" x2="2.1" y2="-1.26" width="0.127" layer="21"/>
<wire x1="-1.95" y1="1.5" x2="1.95" y2="1.5" width="0.127" layer="51"/>
<wire x1="-1.95" y1="-1.5" x2="-1.95" y2="1.5" width="0.127" layer="51"/>
<wire x1="-1.95" y1="-1.5" x2="1.95" y2="-1.5" width="0.127" layer="51"/>
<wire x1="1.95" y1="1.5" x2="1.95" y2="-1.5" width="0.127" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SW_EVP-AKE31A_PAN">
<text x="0" y="-0.97155" size="1" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-0.97155" size="1" layer="27" align="center">&gt;VALUE</text>
<text x="0" y="-0.97155" size="1" layer="51" align="center">&gt;NAME</text>
<text x="-3.940175" y="-0.97155" size="1" layer="21" align="center">*</text>
<text x="-3.940175" y="-0.97155" size="1" layer="51" align="center">*</text>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="-2.22885" y="0.7493"/>
<vertex x="-1.23825" y="0.7493"/>
<vertex x="-1.23825" y="1.2573"/>
<vertex x="-2.22885" y="1.2573"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="1.23825" y="0.7493"/>
<vertex x="2.22885" y="0.7493"/>
<vertex x="2.22885" y="1.2573"/>
<vertex x="1.23825" y="1.2573"/>
</polygon>
<polygon width="0.1524" layer="1" pour="solid">
<vertex x="-2.22885" y="0.7493"/>
<vertex x="-1.23825" y="0.7493"/>
<vertex x="-1.23825" y="1.2573"/>
<vertex x="-2.22885" y="1.2573"/>
</polygon>
<polygon width="0.1524" layer="1" pour="solid">
<vertex x="1.23825" y="0.7493"/>
<vertex x="2.22885" y="0.7493"/>
<vertex x="2.22885" y="1.2573"/>
<vertex x="1.23825" y="1.2573"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="-2.22885" y="0.7493"/>
<vertex x="-1.23825" y="0.7493"/>
<vertex x="-1.23825" y="1.2573"/>
<vertex x="-2.22885" y="1.2573"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="1.23825" y="0.7493"/>
<vertex x="2.22885" y="0.7493"/>
<vertex x="2.22885" y="1.2573"/>
<vertex x="1.23825" y="1.2573"/>
</polygon>
<text x="-3.940175" y="-0.97155" size="1" layer="21" align="center">*</text>
<text x="-3.940175" y="-0.97155" size="1" layer="51" align="center">*</text>
<wire x1="0.829309375" y1="1.1557" x2="-0.829309375" y2="1.1557" width="0.1524" layer="21"/>
<wire x1="-1.9558" y1="-1.0287" x2="1.9558" y2="-1.0287" width="0.0254" layer="51"/>
<wire x1="1.9558" y1="-1.0287" x2="1.9558" y2="1.0287" width="0.0254" layer="51"/>
<wire x1="1.9558" y1="1.0287" x2="-1.9558" y2="1.0287" width="0.0254" layer="51"/>
<wire x1="-1.9558" y1="1.0287" x2="-1.9558" y2="-1.0287" width="0.0254" layer="51"/>
<wire x1="-0.829309375" y1="0.9017" x2="0.829309375" y2="0.9017" width="0.1524" layer="21"/>
<wire x1="0.8763" y1="1.503978125" x2="0.8763" y2="1.9939" width="0.1524" layer="21"/>
<wire x1="0.8763" y1="1.9939" x2="-0.8763" y2="1.9939" width="0.1524" layer="21"/>
<wire x1="-0.8763" y1="1.9939" x2="-0.8763" y2="1.503978125" width="0.1524" layer="21"/>
<wire x1="-0.7493" y1="1.0287" x2="0.7493" y2="1.0287" width="0.0254" layer="51"/>
<wire x1="0.7493" y1="1.0287" x2="0.7493" y2="1.8669" width="0.0254" layer="51"/>
<wire x1="0.7493" y1="1.8669" x2="-0.7493" y2="1.8669" width="0.0254" layer="51"/>
<wire x1="-0.7493" y1="1.8669" x2="-0.7493" y2="1.0287" width="0.0254" layer="51"/>
<wire x1="-0.9525" y1="-1.92405" x2="0.9525" y2="-1.92405" width="0.1524" layer="39"/>
<wire x1="0.9525" y1="-1.92405" x2="0.9525" y2="-1.77165" width="0.1524" layer="39"/>
<wire x1="0.9525" y1="-1.77165" x2="2.009775" y2="-1.77165" width="0.1524" layer="39"/>
<wire x1="2.009775" y1="-1.77165" x2="2.009775" y2="-1.2827" width="0.1524" layer="39"/>
<wire x1="2.009775" y1="-1.2827" x2="2.2098" y2="-1.2827" width="0.1524" layer="39"/>
<wire x1="2.2098" y1="-1.2827" x2="2.2098" y2="-0.3302" width="0.1524" layer="39"/>
<wire x1="2.2098" y1="-0.3302" x2="2.55905" y2="-0.3302" width="0.1524" layer="39"/>
<wire x1="2.55905" y1="-0.3302" x2="2.55905" y2="1.5875" width="0.1524" layer="39"/>
<wire x1="2.55905" y1="1.5875" x2="1.0033" y2="1.5875" width="0.1524" layer="39"/>
<wire x1="1.0033" y1="1.5875" x2="1.0033" y2="2.1209" width="0.1524" layer="39"/>
<wire x1="1.0033" y1="2.1209" x2="-1.0033" y2="2.1209" width="0.1524" layer="39"/>
<wire x1="-1.0033" y1="2.1209" x2="-1.0033" y2="1.5875" width="0.1524" layer="39"/>
<wire x1="-1.0033" y1="1.5875" x2="-2.55905" y2="1.5875" width="0.1524" layer="39"/>
<wire x1="-2.55905" y1="1.5875" x2="-2.55905" y2="-0.3302" width="0.1524" layer="39"/>
<wire x1="-2.55905" y1="-0.3302" x2="-2.2098" y2="-0.3302" width="0.1524" layer="39"/>
<wire x1="-2.2098" y1="-0.3302" x2="-2.2098" y2="-1.2827" width="0.1524" layer="39"/>
<wire x1="-2.2098" y1="-1.2827" x2="-2.009775" y2="-1.2827" width="0.1524" layer="39"/>
<wire x1="-2.009775" y1="-1.2827" x2="-2.009775" y2="-1.77165" width="0.1524" layer="39"/>
<wire x1="-2.009775" y1="-1.77165" x2="-0.9525" y2="-1.77165" width="0.1524" layer="39"/>
<wire x1="-0.9525" y1="-1.77165" x2="-0.9525" y2="-1.92405" width="0.1524" layer="39"/>
<smd name="1" x="-1.400175" y="-0.97155" dx="0.7112" dy="1.0922" layer="1"/>
<smd name="2" x="1.400175" y="-0.97155" dx="0.7112" dy="1.0922" layer="1"/>
<pad name="3" x="-1.84785" y="0.381" drill="0.5588" diameter="0.9144" shape="square"/>
<pad name="4" x="1.84785" y="0.381" drill="0.5588" diameter="0.9144" shape="square"/>
<smd name="5" x="0" y="-1.12395" dx="1.397" dy="1.0922" layer="1"/>
</package>
<package name="XTAL_2016-4">
<description>Converted from KiCad footprint Crystal:Crystal_SMD_2016-4Pin_2.0x1.6mm</description>
<smd name="1" x="-0.7" y="-0.55" dx="0.9" dy="0.8" layer="1" roundness="50"/>
<smd name="2" x="0.7" y="-0.55" dx="0.9" dy="0.8" layer="1" roundness="50"/>
<smd name="3" x="0.7" y="0.55" dx="0.9" dy="0.8" layer="1" roundness="50"/>
<smd name="4" x="-0.7" y="0.55" dx="0.9" dy="0.8" layer="1" roundness="50"/>
<wire x1="-1.41" y1="1.21" x2="-1.41" y2="-1.21" width="0.127" layer="21"/>
<wire x1="-1.41" y1="-1.21" x2="1.41" y2="-1.21" width="0.127" layer="21"/>
<text x="0" y="1.15" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.15" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="XTAL_2012-2">
<description>Converted from KiCad footprint Crystal:Crystal_SMD_2012-2Pin_2.0x1.2mm</description>
<smd name="1" x="-0.7" y="0" dx="0.6" dy="1.1" layer="1" roundness="50"/>
<smd name="2" x="0.7" y="0" dx="0.6" dy="1.1" layer="1" roundness="50"/>
<wire x1="-1.26" y1="0.86" x2="-1.26" y2="-0.86" width="0.127" layer="21"/>
<wire x1="-1.26" y1="-0.86" x2="1.26" y2="-0.86" width="0.127" layer="21"/>
<wire x1="1.26" y1="0.86" x2="-1.26" y2="0.86" width="0.127" layer="21"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="TP_D1.0">
<description>Converted from KiCad footprint TestPoint:TestPoint_Pad_D1.0mm</description>
<smd name="1" x="0" y="0" dx="1" dy="1" layer="1" roundness="100" cream="no"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="TP_D2.0">
<description>Converted from KiCad footprint TestPoint:TestPoint_Pad_D2.0mm</description>
<smd name="1" x="0" y="0" dx="2" dy="2" layer="1" roundness="100" cream="no"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="PAD_2.0X2.0">
<description>Converted from KiCad footprint TestPoint:TestPoint_Pad_2.0x2.0mm</description>
<smd name="1" x="0" y="0" dx="2" dy="2" layer="1" cream="no"/>
<wire x1="-1.2" y1="1.2" x2="1.2" y2="1.2" width="0.127" layer="21"/>
<wire x1="-1.2" y1="-1.2" x2="-1.2" y2="1.2" width="0.127" layer="21"/>
<wire x1="1.2" y1="1.2" x2="1.2" y2="-1.2" width="0.127" layer="21"/>
<wire x1="1.2" y1="-1.2" x2="-1.2" y2="-1.2" width="0.127" layer="21"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="ANT_2450AT18D0100">
<description>Johanson 2450AT18D0100002E chip antenna 3.2x1.6 mm, fed from the left (pin 1 = feed; pins 2, 3, 4 = ground). Land pattern per Johanson Rev 5.0: four 1.0x0.6 mm lands, overall 4.0x1.9 mm. Needs a 4.0 x 6.0 mm ground clearance on ALL layers at the board edge.</description>
<smd name="1" x="-1.5" y="-0.65" dx="1" dy="0.6" layer="1"/>
<smd name="2" x="1.5" y="-0.65" dx="1" dy="0.6" layer="1"/>
<smd name="3" x="1.5" y="0.65" dx="1" dy="0.6" layer="1"/>
<smd name="4" x="-1.5" y="0.65" dx="1" dy="0.6" layer="1"/>
<wire x1="-1.6" y1="-0.8" x2="1.6" y2="-0.8" width="0.127" layer="51"/>
<wire x1="1.6" y1="-0.8" x2="1.6" y2="0.8" width="0.127" layer="51"/>
<wire x1="1.6" y1="0.8" x2="-1.6" y2="0.8" width="0.127" layer="51"/>
<wire x1="-1.6" y1="0.8" x2="-1.6" y2="-0.8" width="0.127" layer="51"/>
<circle x="-2.4" y="-0.65" radius="0.15" width="0.3" layer="21"/>
<text x="0" y="1.5" size="0.6" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.5" size="0.6" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="QFN48_6X6_NRF54L">
<description>nRF54L15/L10/L05 QFAA, QFN48 6x6 mm, 0.4 mm pitch. Land pattern as in the Nordic nRF54L15-QFAA reference layout v0.8: lands 0.20x0.65 mm centred 3.025 mm from the package centre, exposed pad 4.70 mm.</description>
<smd name="1" x="-3.025" y="2.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="2" x="-3.025" y="1.8" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="3" x="-3.025" y="1.4" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="4" x="-3.025" y="1" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="5" x="-3.025" y="0.6" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="6" x="-3.025" y="0.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="7" x="-3.025" y="-0.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="8" x="-3.025" y="-0.6" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="9" x="-3.025" y="-1" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="10" x="-3.025" y="-1.4" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="11" x="-3.025" y="-1.8" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="12" x="-3.025" y="-2.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="13" x="-2.2" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="14" x="-1.8" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="15" x="-1.4" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="16" x="-1" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="17" x="-0.6" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="18" x="-0.2" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="19" x="0.2" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="20" x="0.6" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="21" x="1" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="22" x="1.4" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="23" x="1.8" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="24" x="2.2" y="-3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="25" x="3.025" y="-2.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="26" x="3.025" y="-1.8" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="27" x="3.025" y="-1.4" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="28" x="3.025" y="-1" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="29" x="3.025" y="-0.6" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="30" x="3.025" y="-0.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="31" x="3.025" y="0.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="32" x="3.025" y="0.6" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="33" x="3.025" y="1" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="34" x="3.025" y="1.4" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="35" x="3.025" y="1.8" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="36" x="3.025" y="2.2" dx="0.65" dy="0.2" layer="1" roundness="30"/>
<smd name="37" x="2.2" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="38" x="1.8" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="39" x="1.4" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="40" x="1" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="41" x="0.6" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="42" x="0.2" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="43" x="-0.2" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="44" x="-0.6" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="45" x="-1" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="46" x="-1.4" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="47" x="-1.8" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="48" x="-2.2" y="3.025" dx="0.2" dy="0.65" layer="1" roundness="30"/>
<smd name="49" x="0" y="0" dx="4.7" dy="4.7" layer="1"/>
<wire x1="-3" y1="-3" x2="3" y2="-3" width="0.127" layer="51"/>
<wire x1="3" y1="-3" x2="3" y2="3" width="0.127" layer="51"/>
<wire x1="3" y1="3" x2="-3" y2="3" width="0.127" layer="51"/>
<wire x1="-3" y1="3" x2="-3" y2="-3" width="0.127" layer="51"/>
<circle x="-3.4" y="3.1" radius="0.15" width="0.3" layer="21"/>
<text x="0" y="3.75" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.75" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="VFQFPN20_3X3_SPV1050">
<description>ST VFQFPN20 3x3x1 mm, 0.4 mm pitch. Land pattern per ST DS10044: lands 0.80x0.20 mm, overall span 3.75 mm, exposed-pad land 1.75 mm.</description>
<smd name="1" x="-1.475" y="0.8" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="2" x="-1.475" y="0.4" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="3" x="-1.475" y="0" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="4" x="-1.475" y="-0.4" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="5" x="-1.475" y="-0.8" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="6" x="-0.8" y="-1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="7" x="-0.4" y="-1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="8" x="0" y="-1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="9" x="0.4" y="-1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="10" x="0.8" y="-1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="11" x="1.475" y="-0.8" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="12" x="1.475" y="-0.4" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="13" x="1.475" y="0" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="14" x="1.475" y="0.4" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="15" x="1.475" y="0.8" dx="0.8" dy="0.2" layer="1" roundness="30"/>
<smd name="16" x="0.8" y="1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="17" x="0.4" y="1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="18" x="0" y="1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="19" x="-0.4" y="1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="20" x="-0.8" y="1.475" dx="0.2" dy="0.8" layer="1" roundness="30"/>
<smd name="EP" x="0" y="0" dx="1.75" dy="1.75" layer="1"/>
<wire x1="-1.5" y1="-1.5" x2="1.5" y2="-1.5" width="0.127" layer="51"/>
<wire x1="1.5" y1="-1.5" x2="1.5" y2="1.5" width="0.127" layer="51"/>
<wire x1="1.5" y1="1.5" x2="-1.5" y2="1.5" width="0.127" layer="51"/>
<wire x1="-1.5" y1="1.5" x2="-1.5" y2="-1.5" width="0.127" layer="51"/>
<circle x="-1.9" y="1.6" radius="0.15" width="0.3" layer="21"/>
<text x="0" y="2.275" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.275" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="QFN24_4X4_CP2102N">
<description>Silicon Labs QFN24 4x4 mm, 0.5 mm pitch. Land pattern per CP2102N datasheet: lands 0.30x0.85 mm on 3.90 mm row centres, exposed pad 2.55 mm with 2x2 paste windows.</description>
<smd name="1" x="-1.95" y="1.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="2" x="-1.95" y="0.75" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="3" x="-1.95" y="0.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="4" x="-1.95" y="-0.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="5" x="-1.95" y="-0.75" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="6" x="-1.95" y="-1.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="7" x="-1.25" y="-1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="8" x="-0.75" y="-1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="9" x="-0.25" y="-1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="10" x="0.25" y="-1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="11" x="0.75" y="-1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="12" x="1.25" y="-1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="13" x="1.95" y="-1.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="14" x="1.95" y="-0.75" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="15" x="1.95" y="-0.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="16" x="1.95" y="0.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="17" x="1.95" y="0.75" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="18" x="1.95" y="1.25" dx="0.85" dy="0.3" layer="1" roundness="30"/>
<smd name="19" x="1.25" y="1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="20" x="0.75" y="1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="21" x="0.25" y="1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="22" x="-0.25" y="1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="23" x="-0.75" y="1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="24" x="-1.25" y="1.95" dx="0.3" dy="0.85" layer="1" roundness="30"/>
<smd name="EP" x="0" y="0" dx="2.55" dy="2.55" layer="1" cream="no"/>
<rectangle x1="-1.05" y1="-1.05" x2="-0.15" y2="-0.15" layer="31"/>
<rectangle x1="0.15" y1="-1.05" x2="1.05" y2="-0.15" layer="31"/>
<rectangle x1="-1.05" y1="0.15" x2="-0.15" y2="1.05" layer="31"/>
<rectangle x1="0.15" y1="0.15" x2="1.05" y2="1.05" layer="31"/>
<wire x1="-2" y1="-2" x2="2" y2="-2" width="0.127" layer="51"/>
<wire x1="2" y1="-2" x2="2" y2="2" width="0.127" layer="51"/>
<wire x1="2" y1="2" x2="-2" y2="2" width="0.127" layer="51"/>
<wire x1="-2" y1="2" x2="-2" y2="-2" width="0.127" layer="51"/>
<circle x="-2.4" y="2.1" radius="0.15" width="0.3" layer="21"/>
<text x="0" y="2.775" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.775" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="WLCSP15_RT6160A">
<description>Richtek WL-CSP-15B 1.4x2.3 mm, 0.4 mm pitch, A1 top-left in top view. NSMD lands 0.24 mm with 0.34 mm mask opening per DS6160A.</description>
<smd name="A1" x="-0.4" y="0.8" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="-0.4" y="0.8" radius="0.085" width="0.17" layer="29"/>
<smd name="A2" x="0" y="0.8" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0" y="0.8" radius="0.085" width="0.17" layer="29"/>
<smd name="A3" x="0.4" y="0.8" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0.4" y="0.8" radius="0.085" width="0.17" layer="29"/>
<smd name="B1" x="-0.4" y="0.4" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="-0.4" y="0.4" radius="0.085" width="0.17" layer="29"/>
<smd name="B2" x="0" y="0.4" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0" y="0.4" radius="0.085" width="0.17" layer="29"/>
<smd name="B3" x="0.4" y="0.4" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0.4" y="0.4" radius="0.085" width="0.17" layer="29"/>
<smd name="C1" x="-0.4" y="0" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="-0.4" y="0" radius="0.085" width="0.17" layer="29"/>
<smd name="C2" x="0" y="0" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0" y="0" radius="0.085" width="0.17" layer="29"/>
<smd name="C3" x="0.4" y="0" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0.4" y="0" radius="0.085" width="0.17" layer="29"/>
<smd name="D1" x="-0.4" y="-0.4" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="-0.4" y="-0.4" radius="0.085" width="0.17" layer="29"/>
<smd name="D2" x="0" y="-0.4" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0" y="-0.4" radius="0.085" width="0.17" layer="29"/>
<smd name="D3" x="0.4" y="-0.4" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0.4" y="-0.4" radius="0.085" width="0.17" layer="29"/>
<smd name="E1" x="-0.4" y="-0.8" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="-0.4" y="-0.8" radius="0.085" width="0.17" layer="29"/>
<smd name="E2" x="0" y="-0.8" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0" y="-0.8" radius="0.085" width="0.17" layer="29"/>
<smd name="E3" x="0.4" y="-0.8" dx="0.24" dy="0.24" layer="1" roundness="100" stop="no"/>
<circle x="0.4" y="-0.8" radius="0.085" width="0.17" layer="29"/>
<wire x1="-0.7" y1="-1.15" x2="0.7" y2="-1.15" width="0.127" layer="51"/>
<wire x1="0.7" y1="-1.15" x2="0.7" y2="1.15" width="0.127" layer="51"/>
<wire x1="0.7" y1="1.15" x2="-0.7" y2="1.15" width="0.127" layer="51"/>
<wire x1="-0.7" y1="1.15" x2="-0.7" y2="-1.15" width="0.127" layer="51"/>
<circle x="-1" y="1.25" radius="0.15" width="0.3" layer="21"/>
<text x="0" y="1.55" size="0.6" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.55" size="0.6" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="TSOT-23-6">
<description>Converted from KiCad footprint Package_TO_SOT_SMD:TSOT-23-6</description>
<smd name="1" x="-1.1375" y="0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="2" x="-1.1375" y="0" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="3" x="-1.1375" y="-0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="4" x="1.1375" y="-0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="5" x="1.1375" y="0" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="6" x="1.1375" y="0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<wire x1="-0.91" y1="1.56" x2="0.91" y2="1.56" width="0.127" layer="21"/>
<wire x1="-0.91" y1="1.51" x2="-0.91" y2="1.56" width="0.127" layer="21"/>
<wire x1="-0.91" y1="-1.56" x2="-0.91" y2="-1.51" width="0.127" layer="21"/>
<wire x1="0.91" y1="1.56" x2="0.91" y2="1.51" width="0.127" layer="21"/>
<wire x1="0.91" y1="-1.51" x2="0.91" y2="-1.56" width="0.127" layer="21"/>
<wire x1="0.91" y1="-1.56" x2="-0.91" y2="-1.56" width="0.127" layer="21"/>
<text x="0" y="1.55" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.55" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SOT-23-6">
<description>Converted from KiCad footprint Package_TO_SOT_SMD:SOT-23-6</description>
<smd name="1" x="-1.1375" y="0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="2" x="-1.1375" y="0" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="3" x="-1.1375" y="-0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="4" x="1.1375" y="-0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="5" x="1.1375" y="0" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<smd name="6" x="1.1375" y="0.95" dx="1.325" dy="0.6" layer="1" roundness="50"/>
<wire x1="-0.91" y1="1.56" x2="0.91" y2="1.56" width="0.127" layer="21"/>
<wire x1="-0.91" y1="1.51" x2="-0.91" y2="1.56" width="0.127" layer="21"/>
<wire x1="-0.91" y1="-1.56" x2="-0.91" y2="-1.51" width="0.127" layer="21"/>
<wire x1="0.91" y1="1.56" x2="0.91" y2="1.51" width="0.127" layer="21"/>
<wire x1="0.91" y1="-1.51" x2="0.91" y2="-1.56" width="0.127" layer="21"/>
<wire x1="0.91" y1="-1.56" x2="-0.91" y2="-1.56" width="0.127" layer="21"/>
<text x="0" y="1.55" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.55" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SOIC-8">
<description>Converted from KiCad footprint Package_SO:SOIC-8_3.9x4.9mm_P1.27mm</description>
<smd name="1" x="-2.475" y="1.905" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<smd name="2" x="-2.475" y="0.635" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<smd name="3" x="-2.475" y="-0.635" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<smd name="4" x="-2.475" y="-1.905" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<smd name="5" x="2.475" y="-1.905" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<smd name="6" x="2.475" y="-0.635" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<smd name="7" x="2.475" y="0.635" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<smd name="8" x="2.475" y="1.905" dx="1.95" dy="0.6" layer="1" roundness="50"/>
<wire x1="-2.06" y1="2.56" x2="2.06" y2="2.56" width="0.127" layer="21"/>
<wire x1="-2.06" y1="2.465" x2="-2.06" y2="2.56" width="0.127" layer="21"/>
<wire x1="-2.06" y1="-2.56" x2="-2.06" y2="-2.465" width="0.127" layer="21"/>
<wire x1="2.06" y1="2.56" x2="2.06" y2="2.465" width="0.127" layer="21"/>
<wire x1="2.06" y1="-2.465" x2="2.06" y2="-2.56" width="0.127" layer="21"/>
<wire x1="2.06" y1="-2.56" x2="-2.06" y2="-2.56" width="0.127" layer="21"/>
<text x="0" y="2.505" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.505" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="USB-C-SMD_GT-USB-7047A">
<text x="0" y="6.45" size="1" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-6.45" size="1" layer="27" align="center">&gt;VALUE</text>
<wire x1="-4.5" y1="-1.22" x2="-4.5" y2="0.1" width="0.25" layer="21"/>
<wire x1="-4.5" y1="-5.4" x2="-4.5" y2="-3.68" width="0.25" layer="21"/>
<wire x1="-4.5" y1="-5.4" x2="4.5" y2="-5.4" width="0.25" layer="21"/>
<wire x1="4.5" y1="-1.22" x2="4.5" y2="0.3" width="0.25" layer="21"/>
<wire x1="4.5" y1="-5.4" x2="4.5" y2="-3.68" width="0.25" layer="21"/>
<circle x="-2.89" y="0.89" radius="0.12" width="0.25" layer="51"/>
<circle x="2.89" y="0.89" radius="0.12" width="0.25" layer="51"/>
<circle x="-5.73" y="2.49" radius="0.03" width="0.06" layer="51"/>
<text x="0" y="0" size="1" layer="51" align="center">&gt;NAME</text>
<pad name="UN_1" x="-2.89" y="0.89" drill="0.8" diameter="0.8"/>
<pad name="UN_2" x="2.89" y="0.89" drill="0.8" diameter="0.8"/>
<smd name="1" x="-5.1" y="1.45" dx="2" dy="2" layer="1"/>
<smd name="2" x="5.1" y="1.45" dx="2" dy="2" layer="1"/>
<smd name="3" x="5.1" y="-2.45" dx="2" dy="2" layer="1"/>
<smd name="4" x="-5.1" y="-2.45" dx="2" dy="2" layer="1"/>
<smd name="A1B12" x="-3.2" y="2.45" dx="0.6" dy="1.3" layer="1"/>
<smd name="A4B9" x="-2.4" y="2.45" dx="0.6" dy="1.3" layer="1"/>
<smd name="A5" x="-1.25" y="2.45" dx="0.3" dy="1.3" layer="1"/>
<smd name="A6" x="-0.25" y="2.45" dx="0.3" dy="1.3" layer="1"/>
<smd name="A7" x="0.25" y="2.45" dx="0.3" dy="1.3" layer="1"/>
<smd name="A8" x="1.25" y="2.45" dx="0.3" dy="1.3" layer="1"/>
<smd name="B1A12" x="3.2" y="2.45" dx="0.6" dy="1.3" layer="1"/>
<smd name="B4A9" x="2.4" y="2.45" dx="0.6" dy="1.3" layer="1"/>
<smd name="B5" x="1.75" y="2.45" dx="0.3" dy="1.3" layer="1"/>
<smd name="B6" x="0.75" y="2.45" dx="0.3" dy="1.3" layer="1"/>
<smd name="B7" x="-0.75" y="2.45" dx="0.3" dy="1.3" layer="1"/>
<smd name="B8" x="-1.75" y="2.45" dx="0.3" dy="1.3" layer="1"/>
</package>
<package name="FH34SRJ24S05SH99">
<description>&lt;b&gt;FH34SRJ-24S-0.5SH(99)-4&lt;/b&gt;&lt;br&gt;
</description>
<smd name="1" x="5.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="2" x="5.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="3" x="4.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="4" x="4.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="5" x="3.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="6" x="3.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="7" x="2.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="8" x="2.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="9" x="1.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="10" x="1.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="11" x="0.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="12" x="0.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="13" x="-0.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="14" x="-0.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="15" x="-1.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="16" x="-1.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="17" x="-2.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="18" x="-2.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="19" x="-3.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="20" x="-3.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="21" x="-4.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="22" x="-4.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="23" x="-5.25" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="24" x="-5.75" y="1.45" dx="0.8" dy="0.3" layer="1" rot="R90"/>
<smd name="MP1" x="6.75" y="-1.05" dx="0.8" dy="0.4" layer="1" rot="R90"/>
<smd name="MP2" x="-6.75" y="-1.05" dx="0.8" dy="0.4" layer="1" rot="R90"/>
<text x="0" y="0.2" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="0.2" size="1.27" layer="27" align="center">&gt;VALUE</text>
<wire x1="-7" y1="1.45" x2="7" y2="1.45" width="0.1" layer="51"/>
<wire x1="7" y1="1.45" x2="7" y2="-1.45" width="0.1" layer="51"/>
<wire x1="7" y1="-1.45" x2="-7" y2="-1.45" width="0.1" layer="51"/>
<wire x1="-7" y1="-1.45" x2="-7" y2="1.45" width="0.1" layer="51"/>
<wire x1="-8" y1="2.85" x2="8" y2="2.85" width="0.1" layer="51"/>
<wire x1="8" y1="2.85" x2="8" y2="-2.45" width="0.1" layer="51"/>
<wire x1="8" y1="-2.45" x2="-8" y2="-2.45" width="0.1" layer="51"/>
<wire x1="-8" y1="-2.45" x2="-8" y2="2.85" width="0.1" layer="51"/>
<wire x1="-6.25" y1="1.45" x2="-7" y2="1.45" width="0.2" layer="21"/>
<wire x1="-7" y1="1.45" x2="-7" y2="0" width="0.2" layer="21"/>
<wire x1="-6.25" y1="-1.45" x2="6" y2="-1.45" width="0.2" layer="21"/>
<wire x1="6.25" y1="1.45" x2="7" y2="1.45" width="0.2" layer="21"/>
<wire x1="7" y1="1.45" x2="7" y2="0" width="0.2" layer="21"/>
<wire x1="5.75" y1="2.4" x2="5.75" y2="2.3" width="0.1" layer="21" curve="180"/>
<wire x1="5.75" y1="2.3" x2="5.75" y2="2.4" width="0.1" layer="21" curve="180"/>
</package>
<package name="TC2030-NL">
<description>Converted from KiCad footprint Connector:Tag-Connect_TC2030-IDC-NL_2x03_P1.27mm_Vertical</description>
<hole x="-2.54" y="0" drill="0.9906"/>
<hole x="2.54" y="1.016" drill="0.9906"/>
<hole x="2.54" y="-1.016" drill="0.9906"/>
<smd name="1" x="-1.27" y="-0.635" dx="0.7874" dy="0.7874" layer="1" roundness="100" cream="no"/>
<smd name="2" x="-1.27" y="0.635" dx="0.7874" dy="0.7874" layer="1" roundness="100" cream="no"/>
<smd name="3" x="0" y="-0.635" dx="0.7874" dy="0.7874" layer="1" roundness="100" cream="no"/>
<smd name="4" x="0" y="0.635" dx="0.7874" dy="0.7874" layer="1" roundness="100" cream="no"/>
<smd name="5" x="1.27" y="-0.635" dx="0.7874" dy="0.7874" layer="1" roundness="100" cream="no"/>
<smd name="6" x="1.27" y="0.635" dx="0.7874" dy="0.7874" layer="1" roundness="100" cream="no"/>
<wire x1="-1.905" y1="-1.27" x2="-1.905" y2="-0.635" width="0.127" layer="21"/>
<wire x1="-1.27" y1="-1.27" x2="-1.905" y2="-1.27" width="0.127" layer="21"/>
<text x="0" y="1.616" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.616" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="L0201">
<description>Inductor 0201, land pattern of the Nordic nRF54L15-QFAA reference layout v0.8 (CAPC0603X03L / INDC0603X03L): two 0.27 x 0.30 mm lands, 0.57 mm centre to centre. Used for the radio matching network, which Nordic asks to copy exactly.</description>
<smd name="1" x="-0.285" y="0" dx="0.27" dy="0.3" layer="1"/>
<smd name="2" x="0.285" y="0" dx="0.27" dy="0.3" layer="1"/>
<wire x1="-0.3" y1="0.15" x2="0.3" y2="0.15" width="0.05" layer="51"/>
<wire x1="0.3" y1="0.15" x2="0.3" y2="-0.15" width="0.05" layer="51"/>
<wire x1="0.3" y1="-0.15" x2="-0.3" y2="-0.15" width="0.05" layer="51"/>
<wire x1="-0.3" y1="-0.15" x2="-0.3" y2="0.15" width="0.05" layer="51"/>
<text x="0" y="0.6" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-0.6" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="R">
<wire x1="-2.54" y1="0.889" x2="2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="0.889" x2="2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="-0.889" x2="-2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.889" x2="-2.54" y2="0.889" width="0.254" layer="94"/>
<text x="-2.54" y="1.778" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-1.778" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="C">
<wire x1="-2.54" y1="0" x2="-0.508" y2="0" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="0.508" y2="0" width="0.1524" layer="94"/>
<wire x1="-0.508" y1="1.524" x2="-0.508" y2="-1.524" width="0.4064" layer="94"/>
<wire x1="0.508" y1="1.524" x2="0.508" y2="-1.524" width="0.4064" layer="94"/>
<text x="-2.54" y="1.778" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-1.778" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="L">
<wire x1="-2.54" y1="0" x2="-1.27" y2="0" width="0.254" layer="94" curve="-180"/>
<wire x1="-1.27" y1="0" x2="0" y2="0" width="0.254" layer="94" curve="-180"/>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.254" layer="94" curve="-180"/>
<wire x1="1.27" y1="0" x2="2.54" y2="0" width="0.254" layer="94" curve="-180"/>
<text x="-2.54" y="1.778" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-1.778" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="FERRITE">
<wire x1="-2.54" y1="0.889" x2="2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="0.889" x2="2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="-0.889" x2="-2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.889" x2="-2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="-1.524" y1="-0.889" x2="-0.508" y2="0.889" width="0.1524" layer="94"/>
<wire x1="-0.508" y1="-0.889" x2="0.508" y2="0.889" width="0.1524" layer="94"/>
<wire x1="0.508" y1="-0.889" x2="1.524" y2="0.889" width="0.1524" layer="94"/>
<text x="-2.54" y="1.778" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-1.778" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="FUSE">
<wire x1="-2.54" y1="0.762" x2="2.54" y2="0.762" width="0.254" layer="94"/>
<wire x1="2.54" y1="0.762" x2="2.54" y2="-0.762" width="0.254" layer="94"/>
<wire x1="2.54" y1="-0.762" x2="-2.54" y2="-0.762" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.762" x2="-2.54" y2="0.762" width="0.254" layer="94"/>
<wire x1="-2.54" y1="0" x2="2.54" y2="0" width="0.1524" layer="94"/>
<text x="-2.54" y="1.778" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-1.778" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="SCHOTTKY">
<wire x1="-2.54" y1="0" x2="-1.27" y2="0" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="1.27" y2="0" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="1.27" x2="-1.27" y2="-1.27" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-1.27" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="-1.27" y2="1.27" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.27" x2="1.27" y2="-1.27" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.27" x2="1.778" y2="1.27" width="0.254" layer="94"/>
<wire x1="1.778" y1="1.27" x2="1.778" y2="0.889" width="0.254" layer="94"/>
<wire x1="1.27" y1="-1.27" x2="0.762" y2="-1.27" width="0.254" layer="94"/>
<wire x1="0.762" y1="-1.27" x2="0.762" y2="-0.889" width="0.254" layer="94"/>
<text x="-2.54" y="2.032" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-2.032" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="A" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="C" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="DIODE">
<wire x1="-2.54" y1="0" x2="-1.27" y2="0" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="1.27" y2="0" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="1.27" x2="-1.27" y2="-1.27" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-1.27" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="-1.27" y2="1.27" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.27" x2="1.27" y2="-1.27" width="0.254" layer="94"/>
<text x="-2.54" y="2.032" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-2.032" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="A" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="C" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="DIODE_DUAL_CC">
<wire x1="-5.08" y1="2.54" x2="-1.27" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="3.81" x2="-1.27" y2="1.27" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.27" x2="1.27" y2="2.54" width="0.254" layer="94"/>
<wire x1="1.27" y1="2.54" x2="-1.27" y2="3.81" width="0.254" layer="94"/>
<wire x1="1.27" y1="3.81" x2="1.27" y2="1.27" width="0.254" layer="94"/>
<wire x1="1.27" y1="2.54" x2="3.048" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-5.08" y1="-2.54" x2="-1.27" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="-1.27" x2="-1.27" y2="-3.81" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-3.81" x2="1.27" y2="-2.54" width="0.254" layer="94"/>
<wire x1="1.27" y1="-2.54" x2="-1.27" y2="-1.27" width="0.254" layer="94"/>
<wire x1="1.27" y1="-1.27" x2="1.27" y2="-3.81" width="0.254" layer="94"/>
<wire x1="1.27" y1="-2.54" x2="3.048" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="3.048" y1="2.54" x2="3.048" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="3.048" y1="0" x2="5.08" y2="0" width="0.1524" layer="94"/>
<text x="-5.08" y="4.572" size="1.27" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.572" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="A1" x="-7.62" y="2.54" visible="off" length="short" direction="pas"/>
<pin name="A2" x="-7.62" y="-2.54" visible="off" length="short" direction="pas"/>
<pin name="K" x="7.62" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="NMOS">
<wire x1="-5.08" y1="0" x2="-2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="-2.54" y1="2.032" x2="-2.54" y2="-2.032" width="0.254" layer="94"/>
<wire x1="-1.778" y1="2.54" x2="-1.778" y2="1.27" width="0.254" layer="94"/>
<wire x1="-1.778" y1="0.635" x2="-1.778" y2="-0.635" width="0.254" layer="94"/>
<wire x1="-1.778" y1="-1.27" x2="-1.778" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-1.778" y1="1.905" x2="0" y2="1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="1.905" x2="0" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-1.778" y1="-1.905" x2="0" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="-1.905" x2="0" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="-1.778" y1="0" x2="0" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="0" x2="0" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="-1.651" y1="0" x2="-0.889" y2="0.508" width="0.254" layer="94"/>
<wire x1="-0.889" y1="0.508" x2="-0.889" y2="-0.508" width="0.254" layer="94"/>
<wire x1="-0.889" y1="-0.508" x2="-1.651" y2="0" width="0.254" layer="94"/>
<text x="-3.048" y="-2.286" size="1" layer="94" align="top-right">N</text>
<text x="1.524" y="0.762" size="1.27" layer="95">&gt;NAME</text>
<text x="1.524" y="-0.762" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="G" x="-7.62" y="0" visible="off" length="short" direction="pas"/>
<pin name="D" x="0" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="S" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
</symbol>
<symbol name="PMOS">
<wire x1="-5.08" y1="0" x2="-2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="-2.54" y1="2.032" x2="-2.54" y2="-2.032" width="0.254" layer="94"/>
<wire x1="-1.778" y1="2.54" x2="-1.778" y2="1.27" width="0.254" layer="94"/>
<wire x1="-1.778" y1="0.635" x2="-1.778" y2="-0.635" width="0.254" layer="94"/>
<wire x1="-1.778" y1="-1.27" x2="-1.778" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-1.778" y1="1.905" x2="0" y2="1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="1.905" x2="0" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-1.778" y1="-1.905" x2="0" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="-1.905" x2="0" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="-1.778" y1="0" x2="0" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="0" x2="0" y2="1.905" width="0.1524" layer="94"/>
<wire x1="-0.127" y1="0" x2="-0.889" y2="0.508" width="0.254" layer="94"/>
<wire x1="-0.889" y1="0.508" x2="-0.889" y2="-0.508" width="0.254" layer="94"/>
<wire x1="-0.889" y1="-0.508" x2="-0.127" y2="0" width="0.254" layer="94"/>
<text x="-3.048" y="-2.286" size="1" layer="94" align="top-right">P</text>
<text x="1.524" y="0.762" size="1.27" layer="95">&gt;NAME</text>
<text x="1.524" y="-0.762" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="G" x="-7.62" y="0" visible="off" length="short" direction="pas"/>
<pin name="S" x="0" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="D" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
</symbol>
<symbol name="PMOS_PASS_GU">
<wire x1="0" y1="5.08" x2="0" y2="2.54" width="0.1524" layer="94"/>
<wire x1="2.032" y1="2.54" x2="-2.032" y2="2.54" width="0.254" layer="94"/>
<wire x1="2.54" y1="1.778" x2="1.27" y2="1.778" width="0.254" layer="94"/>
<wire x1="0.635" y1="1.778" x2="-0.635" y2="1.778" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.778" x2="-2.54" y2="1.778" width="0.254" layer="94"/>
<wire x1="1.905" y1="1.778" x2="1.905" y2="0" width="0.1524" layer="94"/>
<wire x1="1.905" y1="0" x2="2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="-1.905" y1="1.778" x2="-1.905" y2="0" width="0.1524" layer="94"/>
<wire x1="-1.905" y1="0" x2="-2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="1.778" x2="0" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="0" x2="1.905" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="0.127" x2="0.508" y2="0.889" width="0.254" layer="94"/>
<wire x1="0.508" y1="0.889" x2="-0.508" y2="0.889" width="0.254" layer="94"/>
<wire x1="-0.508" y1="0.889" x2="0" y2="0.127" width="0.254" layer="94"/>
<text x="-1.27" y="3.81" size="1" layer="94" align="bottom-right">P</text>
<text x="3.048" y="4.064" size="1.27" layer="95">&gt;NAME</text>
<text x="3.048" y="3.556" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="G" x="0" y="7.62" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="S" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<pin name="D" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
</symbol>
<symbol name="PMOS_SOURCE_DOWN">
<wire x1="-5.08" y1="0" x2="-2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="-2.54" y1="-2.032" x2="-2.54" y2="2.032" width="0.254" layer="94"/>
<wire x1="-1.778" y1="-2.54" x2="-1.778" y2="-1.27" width="0.254" layer="94"/>
<wire x1="-1.778" y1="-0.635" x2="-1.778" y2="0.635" width="0.254" layer="94"/>
<wire x1="-1.778" y1="1.27" x2="-1.778" y2="2.54" width="0.254" layer="94"/>
<wire x1="-1.778" y1="-1.905" x2="0" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="-1.905" x2="0" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="-1.778" y1="1.905" x2="0" y2="1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="1.905" x2="0" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-1.778" y1="0" x2="0" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="0" x2="0" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="-0.127" y1="0" x2="-0.889" y2="-0.508" width="0.254" layer="94"/>
<wire x1="-0.889" y1="-0.508" x2="-0.889" y2="0.508" width="0.254" layer="94"/>
<wire x1="-0.889" y1="0.508" x2="-0.127" y2="0" width="0.254" layer="94"/>
<text x="-3.048" y="-2.286" size="1" layer="94" align="top-right">P</text>
<text x="1.524" y="0.762" size="1.27" layer="95">&gt;NAME</text>
<text x="1.524" y="-0.762" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="G" x="-7.62" y="0" visible="off" length="short" direction="pas"/>
<pin name="S" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
<pin name="D" x="0" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
</symbol>
<symbol name="PMOS_PASS_GDM">
<wire x1="0" y1="-5.08" x2="0" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="-2.032" y1="-2.54" x2="2.032" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-1.778" x2="-1.27" y2="-1.778" width="0.254" layer="94"/>
<wire x1="-0.635" y1="-1.778" x2="0.635" y2="-1.778" width="0.254" layer="94"/>
<wire x1="1.27" y1="-1.778" x2="2.54" y2="-1.778" width="0.254" layer="94"/>
<wire x1="-1.905" y1="-1.778" x2="-1.905" y2="0" width="0.1524" layer="94"/>
<wire x1="-1.905" y1="0" x2="-2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="1.905" y1="-1.778" x2="1.905" y2="0" width="0.1524" layer="94"/>
<wire x1="1.905" y1="0" x2="2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="-1.778" x2="0" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="0" x2="-1.905" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="-0.127" x2="-0.508" y2="-0.889" width="0.254" layer="94"/>
<wire x1="-0.508" y1="-0.889" x2="0.508" y2="-0.889" width="0.254" layer="94"/>
<wire x1="0.508" y1="-0.889" x2="0" y2="-0.127" width="0.254" layer="94"/>
<text x="-1.27" y="-3.81" size="1" layer="94" align="top-right">P</text>
<text x="3.048" y="-2.286" size="1.27" layer="95">&gt;NAME</text>
<text x="3.048" y="-2.794" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="G" x="0" y="-7.62" visible="off" length="short" direction="pas" rot="R90"/>
<pin name="S" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="D" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="NPN">
<wire x1="-5.08" y1="0" x2="-2.032" y2="0" width="0.1524" layer="94"/>
<wire x1="-2.032" y1="2.032" x2="-2.032" y2="-2.032" width="0.4064" layer="94"/>
<wire x1="-2.032" y1="0.762" x2="0" y2="2.54" width="0.254" layer="94"/>
<wire x1="-2.032" y1="-0.762" x2="0" y2="-2.54" width="0.254" layer="94"/>
<wire x1="0" y1="-2.54" x2="-1.143" y2="-2.159" width="0.254" layer="94"/>
<wire x1="-1.143" y1="-2.159" x2="-0.508" y2="-1.27" width="0.254" layer="94"/>
<wire x1="-0.508" y1="-1.27" x2="0" y2="-2.54" width="0.254" layer="94"/>
<text x="1.524" y="0.762" size="1.27" layer="95">&gt;NAME</text>
<text x="1.524" y="-0.762" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="B" x="-7.62" y="0" visible="off" length="short" direction="pas"/>
<pin name="C" x="0" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="E" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
</symbol>
<symbol name="SW_PUSH">
<wire x1="-2.54" y1="0" x2="-1.524" y2="0" width="0.1524" layer="94"/>
<wire x1="1.524" y1="0" x2="2.54" y2="0" width="0.1524" layer="94"/>
<circle x="-1.27" y="0" radius="0.254" width="0.254" layer="94"/>
<circle x="1.27" y="0" radius="0.254" width="0.254" layer="94"/>
<wire x1="-1.524" y1="1.143" x2="1.524" y2="1.143" width="0.254" layer="94"/>
<wire x1="0" y1="1.143" x2="0" y2="2.032" width="0.254" layer="94"/>
<text x="-2.54" y="1.778" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-1.778" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="XTAL_GND">
<wire x1="-2.54" y1="0" x2="-1.143" y2="0" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="1.143" y2="0" width="0.1524" layer="94"/>
<wire x1="-1.143" y1="1.524" x2="-1.143" y2="-1.524" width="0.254" layer="94"/>
<wire x1="1.143" y1="1.524" x2="1.143" y2="-1.524" width="0.254" layer="94"/>
<wire x1="-0.508" y1="1.778" x2="0.508" y2="1.778" width="0.254" layer="94"/>
<wire x1="0.508" y1="1.778" x2="0.508" y2="-1.778" width="0.254" layer="94"/>
<wire x1="0.508" y1="-1.778" x2="-0.508" y2="-1.778" width="0.254" layer="94"/>
<wire x1="-0.508" y1="-1.778" x2="-0.508" y2="1.778" width="0.254" layer="94"/>
<wire x1="-2.286" y1="2.286" x2="2.286" y2="2.286" width="0.1524" layer="94"/>
<wire x1="-2.286" y1="-2.286" x2="2.286" y2="-2.286" width="0.1524" layer="94"/>
<wire x1="-2.286" y1="2.286" x2="-2.286" y2="-2.286" width="0.1524" layer="94"/>
<wire x1="2.286" y1="2.286" x2="2.286" y2="-2.286" width="0.1524" layer="94"/>
<wire x1="0" y1="-2.286" x2="0" y2="-2.54" width="0.1524" layer="94"/>
<text x="-2.54" y="2.794" size="1.27" layer="95">&gt;NAME</text>
<text x="0.762" y="-2.794" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<pin name="GND" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
</symbol>
<symbol name="XTAL">
<wire x1="-2.54" y1="0" x2="-1.143" y2="0" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="1.143" y2="0" width="0.1524" layer="94"/>
<wire x1="-1.143" y1="1.524" x2="-1.143" y2="-1.524" width="0.254" layer="94"/>
<wire x1="1.143" y1="1.524" x2="1.143" y2="-1.524" width="0.254" layer="94"/>
<wire x1="-0.508" y1="1.778" x2="0.508" y2="1.778" width="0.254" layer="94"/>
<wire x1="0.508" y1="1.778" x2="0.508" y2="-1.778" width="0.254" layer="94"/>
<wire x1="0.508" y1="-1.778" x2="-0.508" y2="-1.778" width="0.254" layer="94"/>
<wire x1="-0.508" y1="-1.778" x2="-0.508" y2="1.778" width="0.254" layer="94"/>
<text x="-2.54" y="1.778" size="1.27" layer="95">&gt;NAME</text>
<text x="-2.54" y="-1.778" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="TESTPAD">
<circle x="-3.81" y="0" radius="1.27" width="0.254" layer="94"/>
<text x="-5.842" y="0" size="1.27" layer="95" align="center-right">&gt;NAME</text>
<pin name="1" x="0" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="WIREPAD">
<circle x="-3.81" y="0" radius="1.27" width="0.254" layer="94"/>
<text x="-5.842" y="0" size="1.27" layer="95" align="center-right">&gt;NAME</text>
<pin name="1" x="0" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="ANTENNA">
<wire x1="0" y1="-2.54" x2="0" y2="2.54" width="0.254" layer="94"/>
<wire x1="-2.032" y1="2.54" x2="0" y2="0" width="0.254" layer="94"/>
<wire x1="2.032" y1="2.54" x2="0" y2="0" width="0.254" layer="94"/>
<wire x1="-2.032" y1="2.54" x2="2.032" y2="2.54" width="0.254" layer="94"/>
<wire x1="5.08" y1="-2.54" x2="5.08" y2="-1.27" width="0.1524" layer="94"/>
<wire x1="3.81" y1="-1.27" x2="6.35" y2="-1.27" width="0.1524" layer="94"/>
<text x="7.62" y="1.524" size="1.27" layer="95">&gt;NAME</text>
<text x="7.62" y="-0.254" size="1.27" layer="96" align="top-left">&gt;VALUE</text>
<pin name="FEED" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
<pin name="GND" x="5.08" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
</symbol>
<symbol name="NRF54L15_QFAA">
<wire x1="-15.24" y1="2.54" x2="15.24" y2="2.54" width="0.254" layer="94"/>
<wire x1="15.24" y1="2.54" x2="15.24" y2="-86.36" width="0.254" layer="94"/>
<wire x1="15.24" y1="-86.36" x2="-15.24" y2="-86.36" width="0.254" layer="94"/>
<wire x1="-15.24" y1="-86.36" x2="-15.24" y2="2.54" width="0.254" layer="94"/>
<text x="-15.24" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-15.24" y="-87.122" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VDD" x="-17.78" y="0" length="short" direction="pas"/>
<pin name="DCC" x="-17.78" y="-5.08" length="short" direction="pas"/>
<pin name="DECD" x="-17.78" y="-10.16" length="short" direction="pas"/>
<pin name="DECA" x="-17.78" y="-12.7" length="short" direction="pas"/>
<pin name="DECRF" x="-17.78" y="-15.24" length="short" direction="pas"/>
<pin name="XC1" x="-17.78" y="-20.32" length="short" direction="pas"/>
<pin name="XC2" x="-17.78" y="-30.48" length="short" direction="pas"/>
<pin name="P1.00/XL1" x="-17.78" y="-38.1" length="short" direction="pas"/>
<pin name="P1.01/XL2" x="-17.78" y="-48.26" length="short" direction="pas"/>
<pin name="SWDIO" x="-17.78" y="-55.88" length="short" direction="pas"/>
<pin name="SWDCLK" x="-17.78" y="-58.42" length="short" direction="pas"/>
<pin name="NRESET" x="-17.78" y="-63.5" length="short" direction="pas"/>
<pin name="VSS_PA" x="-17.78" y="-81.28" length="short" direction="pas"/>
<pin name="VSS" x="-17.78" y="-83.82" length="short" direction="pas"/>
<pin name="P0.00" x="17.78" y="0" length="short" direction="pas" rot="R180"/>
<pin name="P0.01" x="17.78" y="-2.54" length="short" direction="pas" rot="R180"/>
<pin name="P0.02" x="17.78" y="-5.08" length="short" direction="pas" rot="R180"/>
<pin name="P0.03" x="17.78" y="-7.62" length="short" direction="pas" rot="R180"/>
<pin name="P0.04" x="17.78" y="-10.16" length="short" direction="pas" rot="R180"/>
<pin name="P1.02/NFC1" x="17.78" y="-15.24" length="short" direction="pas" rot="R180"/>
<pin name="P1.03/NFC2" x="17.78" y="-17.78" length="short" direction="pas" rot="R180"/>
<pin name="P1.04/AIN0" x="17.78" y="-20.32" length="short" direction="pas" rot="R180"/>
<pin name="P1.05/AIN1" x="17.78" y="-22.86" length="short" direction="pas" rot="R180"/>
<pin name="P1.06/AIN2" x="17.78" y="-25.4" length="short" direction="pas" rot="R180"/>
<pin name="P1.07/AIN3" x="17.78" y="-27.94" length="short" direction="pas" rot="R180"/>
<pin name="P1.08" x="17.78" y="-30.48" length="short" direction="pas" rot="R180"/>
<pin name="P1.09" x="17.78" y="-33.02" length="short" direction="pas" rot="R180"/>
<pin name="P1.10" x="17.78" y="-35.56" length="short" direction="pas" rot="R180"/>
<pin name="P1.11/AIN4" x="17.78" y="-38.1" length="short" direction="pas" rot="R180"/>
<pin name="P1.12/AIN5" x="17.78" y="-40.64" length="short" direction="pas" rot="R180"/>
<pin name="P1.13/AIN6" x="17.78" y="-43.18" length="short" direction="pas" rot="R180"/>
<pin name="P1.14/AIN7" x="17.78" y="-45.72" length="short" direction="pas" rot="R180"/>
<pin name="P2.00" x="17.78" y="-50.8" length="short" direction="pas" rot="R180"/>
<pin name="P2.01" x="17.78" y="-53.34" length="short" direction="pas" rot="R180"/>
<pin name="P2.02" x="17.78" y="-55.88" length="short" direction="pas" rot="R180"/>
<pin name="P2.03" x="17.78" y="-58.42" length="short" direction="pas" rot="R180"/>
<pin name="P2.04" x="17.78" y="-60.96" length="short" direction="pas" rot="R180"/>
<pin name="P2.05" x="17.78" y="-63.5" length="short" direction="pas" rot="R180"/>
<pin name="P2.06" x="17.78" y="-66.04" length="short" direction="pas" rot="R180"/>
<pin name="P2.07/SWO" x="17.78" y="-68.58" length="short" direction="pas" rot="R180"/>
<pin name="P2.08" x="17.78" y="-71.12" length="short" direction="pas" rot="R180"/>
<pin name="P2.09" x="17.78" y="-73.66" length="short" direction="pas" rot="R180"/>
<pin name="P2.10" x="17.78" y="-76.2" length="short" direction="pas" rot="R180"/>
<pin name="ANT" x="17.78" y="-81.28" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="SPV1050">
<wire x1="-12.7" y1="2.54" x2="12.7" y2="2.54" width="0.254" layer="94"/>
<wire x1="12.7" y1="2.54" x2="12.7" y2="-43.18" width="0.254" layer="94"/>
<wire x1="12.7" y1="-43.18" x2="-12.7" y2="-43.18" width="0.254" layer="94"/>
<wire x1="-12.7" y1="-43.18" x2="-12.7" y2="2.54" width="0.254" layer="94"/>
<text x="-12.7" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-43.942" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="IN_HV" x="-15.24" y="0" length="short" direction="pas"/>
<pin name="L_HV" x="-15.24" y="-5.08" length="short" direction="pas"/>
<pin name="IN_LV" x="-15.24" y="-15.24" length="short" direction="pas"/>
<pin name="MPP" x="-15.24" y="-20.32" length="short" direction="pas"/>
<pin name="MPP_SET" x="-15.24" y="-22.86" length="short" direction="pas"/>
<pin name="MPP_REF" x="-15.24" y="-25.4" length="short" direction="pas"/>
<pin name="CONF" x="-15.24" y="-30.48" length="short" direction="pas"/>
<pin name="LDO1_EN" x="-15.24" y="-33.02" length="short" direction="pas"/>
<pin name="LDO2_EN" x="-15.24" y="-35.56" length="short" direction="pas"/>
<pin name="GND" x="-15.24" y="-40.64" length="short" direction="pas"/>
<pin name="STORE" x="15.24" y="0" length="short" direction="pas" rot="R180"/>
<pin name="BATT" x="15.24" y="-5.08" length="short" direction="pas" rot="R180"/>
<pin name="UVP" x="15.24" y="-10.16" length="short" direction="pas" rot="R180"/>
<pin name="EOC" x="15.24" y="-12.7" length="short" direction="pas" rot="R180"/>
<pin name="BATT_CHG" x="15.24" y="-25.4" length="short" direction="pas" rot="R180"/>
<pin name="BATT_CONN" x="15.24" y="-27.94" length="short" direction="pas" rot="R180"/>
<pin name="LDO1" x="15.24" y="-33.02" length="short" direction="pas" rot="R180"/>
<pin name="LDO2" x="15.24" y="-35.56" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="CP2102N_QFN24">
<wire x1="-10.16" y1="2.54" x2="10.16" y2="2.54" width="0.254" layer="94"/>
<wire x1="10.16" y1="2.54" x2="10.16" y2="-48.26" width="0.254" layer="94"/>
<wire x1="10.16" y1="-48.26" x2="-10.16" y2="-48.26" width="0.254" layer="94"/>
<wire x1="-10.16" y1="-48.26" x2="-10.16" y2="2.54" width="0.254" layer="94"/>
<text x="-10.16" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-10.16" y="-49.022" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VREGIN" x="-12.7" y="0" length="short" direction="pas"/>
<pin name="VBUS" x="-12.7" y="-2.54" length="short" direction="pas"/>
<pin name="VDD" x="-12.7" y="-7.62" length="short" direction="pas"/>
<pin name="VIO" x="-12.7" y="-10.16" length="short" direction="pas"/>
<pin name="RSTB" x="-12.7" y="-15.24" length="short" direction="pas"/>
<pin name="D+" x="-12.7" y="-20.32" length="short" direction="pas"/>
<pin name="D-" x="-12.7" y="-22.86" length="short" direction="pas"/>
<pin name="GND" x="-12.7" y="-27.94" length="short" direction="pas"/>
<pin name="TXD" x="12.7" y="0" length="short" direction="pas" rot="R180"/>
<pin name="RXD" x="12.7" y="-5.08" length="short" direction="pas" rot="R180"/>
<pin name="RTS" x="12.7" y="-10.16" length="short" direction="pas" rot="R180"/>
<pin name="DTR" x="12.7" y="-12.7" length="short" direction="pas" rot="R180"/>
<pin name="CTS" x="12.7" y="-17.78" length="short" direction="pas" rot="R180"/>
<pin name="DSR" x="12.7" y="-20.32" length="short" direction="pas" rot="R180"/>
<pin name="DCD" x="12.7" y="-22.86" length="short" direction="pas" rot="R180"/>
<pin name="RI/CLK" x="12.7" y="-25.4" length="short" direction="pas" rot="R180"/>
<pin name="SUSPEND" x="12.7" y="-30.48" length="short" direction="pas" rot="R180"/>
<pin name="SUSPENDB" x="12.7" y="-33.02" length="short" direction="pas" rot="R180"/>
<pin name="GPIO.0" x="12.7" y="-38.1" length="short" direction="pas" rot="R180"/>
<pin name="GPIO.1" x="12.7" y="-40.64" length="short" direction="pas" rot="R180"/>
<pin name="GPIO.2" x="12.7" y="-43.18" length="short" direction="pas" rot="R180"/>
<pin name="GPIO.3" x="12.7" y="-45.72" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="RT6160A">
<wire x1="-7.62" y1="2.54" x2="7.62" y2="2.54" width="0.254" layer="94"/>
<wire x1="7.62" y1="2.54" x2="7.62" y2="-22.86" width="0.254" layer="94"/>
<wire x1="7.62" y1="-22.86" x2="-7.62" y2="-22.86" width="0.254" layer="94"/>
<wire x1="-7.62" y1="-22.86" x2="-7.62" y2="2.54" width="0.254" layer="94"/>
<text x="-7.62" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-7.62" y="-23.622" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VIN" x="-10.16" y="0" length="short" direction="pas"/>
<pin name="EN" x="-10.16" y="-2.54" length="short" direction="pas"/>
<pin name="VSEL" x="-10.16" y="-5.08" length="short" direction="pas"/>
<pin name="SCL" x="-10.16" y="-10.16" length="short" direction="pas"/>
<pin name="SDA" x="-10.16" y="-12.7" length="short" direction="pas"/>
<pin name="AGND" x="-10.16" y="-17.78" length="short" direction="pas"/>
<pin name="PGND" x="-10.16" y="-20.32" length="short" direction="pas"/>
<pin name="SW1" x="10.16" y="0" length="short" direction="pas" rot="R180"/>
<pin name="SW2" x="10.16" y="-10.16" length="short" direction="pas" rot="R180"/>
<pin name="VOUT" x="10.16" y="-15.24" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="TPL5111">
<wire x1="-12.7" y1="2.54" x2="12.7" y2="2.54" width="0.254" layer="94"/>
<wire x1="12.7" y1="2.54" x2="12.7" y2="-15.24" width="0.254" layer="94"/>
<wire x1="12.7" y1="-15.24" x2="-12.7" y2="-15.24" width="0.254" layer="94"/>
<wire x1="-12.7" y1="-15.24" x2="-12.7" y2="2.54" width="0.254" layer="94"/>
<text x="-12.7" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-16.002" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VDD" x="-15.24" y="0" length="short" direction="pas"/>
<pin name="EN/ONE_SHOT" x="-15.24" y="-2.54" length="short" direction="pas"/>
<pin name="DELAY/M_DRV" x="-15.24" y="-7.62" length="short" direction="pas"/>
<pin name="GND" x="-15.24" y="-12.7" length="short" direction="pas"/>
<pin name="DRVN" x="15.24" y="0" length="short" direction="pas" rot="R180"/>
<pin name="DONE" x="15.24" y="-7.62" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="USBLC6-2SC6">
<wire x1="-7.62" y1="2.54" x2="7.62" y2="2.54" width="0.254" layer="94"/>
<wire x1="7.62" y1="2.54" x2="7.62" y2="-5.08" width="0.254" layer="94"/>
<wire x1="7.62" y1="-5.08" x2="-7.62" y2="-5.08" width="0.254" layer="94"/>
<wire x1="-7.62" y1="-5.08" x2="-7.62" y2="2.54" width="0.254" layer="94"/>
<text x="-7.62" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-7.62" y="-5.842" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="IO1" x="-10.16" y="0" length="short" direction="pas"/>
<pin name="IO2" x="-10.16" y="-2.54" length="short" direction="pas"/>
<pin name="VBUS" x="10.16" y="0" length="short" direction="pas" rot="R180"/>
<pin name="GND" x="10.16" y="-2.54" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="SN74LVC1T45">
<wire x1="-10.16" y1="2.54" x2="10.16" y2="2.54" width="0.254" layer="94"/>
<wire x1="10.16" y1="2.54" x2="10.16" y2="-17.78" width="0.254" layer="94"/>
<wire x1="10.16" y1="-17.78" x2="-10.16" y2="-17.78" width="0.254" layer="94"/>
<wire x1="-10.16" y1="-17.78" x2="-10.16" y2="2.54" width="0.254" layer="94"/>
<text x="-10.16" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-10.16" y="-18.542" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VCCA" x="-12.7" y="0" length="short" direction="pas"/>
<pin name="DIR" x="-12.7" y="-5.08" length="short" direction="pas"/>
<pin name="A" x="-12.7" y="-10.16" length="short" direction="pas"/>
<pin name="GND" x="-12.7" y="-15.24" length="short" direction="pas"/>
<pin name="VCCB" x="12.7" y="0" length="short" direction="pas" rot="R180"/>
<pin name="B" x="12.7" y="-10.16" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="FRAM_SPI">
<wire x1="-7.62" y1="2.54" x2="7.62" y2="2.54" width="0.254" layer="94"/>
<wire x1="7.62" y1="2.54" x2="7.62" y2="-25.4" width="0.254" layer="94"/>
<wire x1="7.62" y1="-25.4" x2="-7.62" y2="-25.4" width="0.254" layer="94"/>
<wire x1="-7.62" y1="-25.4" x2="-7.62" y2="2.54" width="0.254" layer="94"/>
<text x="-7.62" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-7.62" y="-26.162" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VDD" x="-10.16" y="0" length="short" direction="pas"/>
<pin name="WP_N" x="-10.16" y="-2.54" length="short" direction="pas"/>
<pin name="HOLD_N" x="-10.16" y="-5.08" length="short" direction="pas"/>
<pin name="CS_N" x="-10.16" y="-10.16" length="short" direction="pas"/>
<pin name="SCK" x="-10.16" y="-12.7" length="short" direction="pas"/>
<pin name="SI" x="-10.16" y="-15.24" length="short" direction="pas"/>
<pin name="SO" x="-10.16" y="-17.78" length="short" direction="pas"/>
<pin name="VSS" x="-10.16" y="-22.86" length="short" direction="pas"/>
</symbol>
<symbol name="USB_C_16P">
<wire x1="-10.16" y1="2.54" x2="10.16" y2="2.54" width="0.254" layer="94"/>
<wire x1="10.16" y1="2.54" x2="10.16" y2="-33.02" width="0.254" layer="94"/>
<wire x1="10.16" y1="-33.02" x2="-10.16" y2="-33.02" width="0.254" layer="94"/>
<wire x1="-10.16" y1="-33.02" x2="-10.16" y2="2.54" width="0.254" layer="94"/>
<text x="-10.16" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-10.16" y="-33.782" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VBUS" x="12.7" y="0" length="short" direction="pas" rot="R180"/>
<pin name="CC1" x="12.7" y="-5.08" length="short" direction="pas" rot="R180"/>
<pin name="CC2" x="12.7" y="-7.62" length="short" direction="pas" rot="R180"/>
<pin name="D+" x="12.7" y="-12.7" length="short" direction="pas" rot="R180"/>
<pin name="D-" x="12.7" y="-15.24" length="short" direction="pas" rot="R180"/>
<pin name="SBU1" x="12.7" y="-20.32" length="short" direction="pas" rot="R180"/>
<pin name="SBU2" x="12.7" y="-22.86" length="short" direction="pas" rot="R180"/>
<pin name="GND" x="12.7" y="-27.94" length="short" direction="pas" rot="R180"/>
<pin name="SHIELD" x="12.7" y="-30.48" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="EPD_FPC24">
<wire x1="-10.16" y1="2.54" x2="10.16" y2="2.54" width="0.254" layer="94"/>
<wire x1="10.16" y1="2.54" x2="10.16" y2="-66.04" width="0.254" layer="94"/>
<wire x1="10.16" y1="-66.04" x2="-10.16" y2="-66.04" width="0.254" layer="94"/>
<wire x1="-10.16" y1="-66.04" x2="-10.16" y2="2.54" width="0.254" layer="94"/>
<text x="-10.16" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-10.16" y="-66.802" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VCOM" x="-12.7" y="0" length="short" direction="pas"/>
<pin name="VGL" x="-12.7" y="-2.54" length="short" direction="pas"/>
<pin name="VSL" x="-12.7" y="-5.08" length="short" direction="pas"/>
<pin name="VGH" x="-12.7" y="-7.62" length="short" direction="pas"/>
<pin name="VSH1" x="-12.7" y="-10.16" length="short" direction="pas"/>
<pin name="VPP" x="-12.7" y="-12.7" length="short" direction="pas"/>
<pin name="VDD" x="-12.7" y="-15.24" length="short" direction="pas"/>
<pin name="VSS" x="-12.7" y="-17.78" length="short" direction="pas"/>
<pin name="VCI" x="-12.7" y="-20.32" length="short" direction="pas"/>
<pin name="VDDIO" x="-12.7" y="-22.86" length="short" direction="pas"/>
<pin name="SDA" x="-12.7" y="-25.4" length="short" direction="pas"/>
<pin name="SCL" x="-12.7" y="-27.94" length="short" direction="pas"/>
<pin name="CS_N" x="-12.7" y="-30.48" length="short" direction="pas"/>
<pin name="DC" x="-12.7" y="-33.02" length="short" direction="pas"/>
<pin name="RES_N" x="-12.7" y="-35.56" length="short" direction="pas"/>
<pin name="BUSY" x="-12.7" y="-38.1" length="short" direction="pas"/>
<pin name="BS1" x="-12.7" y="-40.64" length="short" direction="pas"/>
<pin name="TSDA" x="-12.7" y="-43.18" length="short" direction="pas"/>
<pin name="TSCL" x="-12.7" y="-45.72" length="short" direction="pas"/>
<pin name="VSH2" x="-12.7" y="-48.26" length="short" direction="pas"/>
<pin name="NC4" x="-12.7" y="-50.8" length="short" direction="pas"/>
<pin name="RESE" x="-12.7" y="-53.34" length="short" direction="pas"/>
<pin name="GDR" x="-12.7" y="-55.88" length="short" direction="pas"/>
<pin name="NC1" x="-12.7" y="-58.42" length="short" direction="pas"/>
<pin name="MP" x="-12.7" y="-63.5" length="short" direction="pas"/>
</symbol>
<symbol name="TC2030-NL">
<wire x1="-10.16" y1="2.54" x2="10.16" y2="2.54" width="0.254" layer="94"/>
<wire x1="10.16" y1="2.54" x2="10.16" y2="-7.62" width="0.254" layer="94"/>
<wire x1="10.16" y1="-7.62" x2="-10.16" y2="-7.62" width="0.254" layer="94"/>
<wire x1="-10.16" y1="-7.62" x2="-10.16" y2="2.54" width="0.254" layer="94"/>
<text x="-10.16" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-10.16" y="-8.382" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VTREF" x="-12.7" y="0" length="short" direction="pas"/>
<pin name="SWDIO" x="-12.7" y="-2.54" length="short" direction="pas"/>
<pin name="NRESET" x="-12.7" y="-5.08" length="short" direction="pas"/>
<pin name="SWCLK" x="12.7" y="0" length="short" direction="pas" rot="R180"/>
<pin name="SWO" x="12.7" y="-2.54" length="short" direction="pas" rot="R180"/>
<pin name="GND" x="12.7" y="-5.08" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="SUP_GND">
<wire x1="-1.524" y1="0" x2="1.524" y2="0" width="0.254" layer="94"/>
<wire x1="-0.9652" y1="-0.635" x2="0.9652" y2="-0.635" width="0.254" layer="94"/>
<wire x1="-0.4064" y1="-1.27" x2="0.4064" y2="-1.27" width="0.254" layer="94"/>
<pin name="GND" x="0" y="0" visible="off" length="point" direction="sup" rot="R270"/>
</symbol>
<symbol name="SUP_3V3">
<wire x1="0" y1="0" x2="0" y2="1.27" width="0.1524" layer="94"/>
<wire x1="-1.524" y1="1.27" x2="1.524" y2="1.27" width="0.254" layer="94"/>
<text x="0" y="1.778" size="1.27" layer="96" align="bottom-center">&gt;VALUE</text>
<pin name="3V3" x="0" y="0" visible="off" length="point" direction="sup" rot="R90"/>
</symbol>
<symbol name="SUP_VBAT">
<wire x1="0" y1="0" x2="0" y2="1.27" width="0.1524" layer="94"/>
<wire x1="-1.524" y1="1.27" x2="1.524" y2="1.27" width="0.254" layer="94"/>
<text x="0" y="1.778" size="1.27" layer="96" align="bottom-center">&gt;VALUE</text>
<pin name="VBAT" x="0" y="0" visible="off" length="point" direction="sup" rot="R90"/>
</symbol>
<symbol name="SUP_VBUS">
<wire x1="0" y1="0" x2="0" y2="1.27" width="0.1524" layer="94"/>
<wire x1="-1.524" y1="1.27" x2="1.524" y2="1.27" width="0.254" layer="94"/>
<text x="0" y="1.778" size="1.27" layer="96" align="bottom-center">&gt;VALUE</text>
<pin name="VBUS" x="0" y="0" visible="off" length="point" direction="sup" rot="R90"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="R0402" prefix="R" uservalue="yes">
<description>Resistor 0402</description>
<gates>
<gate name="G$1" symbol="R" x="0" y="0"/>
</gates>
<devices>
<device name="" package="R0402">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="R0805" prefix="R" uservalue="yes">
<description>Resistor 0805</description>
<gates>
<gate name="G$1" symbol="R" x="0" y="0"/>
</gates>
<devices>
<device name="" package="R0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="C0402" prefix="C" uservalue="yes">
<description>Capacitor 0402</description>
<gates>
<gate name="G$1" symbol="C" x="0" y="0"/>
</gates>
<devices>
<device name="" package="C0402">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="C0603" prefix="C" uservalue="yes">
<description>Capacitor 0603</description>
<gates>
<gate name="G$1" symbol="C" x="0" y="0"/>
</gates>
<devices>
<device name="" package="C0603">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="C0805" prefix="C" uservalue="yes">
<description>Capacitor 0805</description>
<gates>
<gate name="G$1" symbol="C" x="0" y="0"/>
</gates>
<devices>
<device name="" package="C0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="C0201" prefix="C" uservalue="yes">
<description>Capacitor 0201 (RF matching, per Nordic reference)</description>
<gates>
<gate name="G$1" symbol="C" x="0" y="0"/>
</gates>
<devices>
<device name="" package="C0201">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="C1206" prefix="C" uservalue="yes">
<description>Capacitor 1206</description>
<gates>
<gate name="G$1" symbol="C" x="0" y="0"/>
</gates>
<devices>
<device name="" package="C1206">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="L0201" prefix="L" uservalue="yes">
<description>Inductor 0201 (RF matching, per Nordic reference)</description>
<gates>
<gate name="G$1" symbol="L" x="0" y="0"/>
</gates>
<devices>
<device name="" package="L0201">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="L0402" prefix="L" uservalue="yes">
<description>Inductor 0402</description>
<gates>
<gate name="G$1" symbol="L" x="0" y="0"/>
</gates>
<devices>
<device name="" package="L0402">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="L0603" prefix="L" uservalue="yes">
<description>Inductor 0603</description>
<gates>
<gate name="G$1" symbol="L" x="0" y="0"/>
</gates>
<devices>
<device name="" package="L0603">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="FB0201" prefix="FB" uservalue="yes">
<description>Ferrite bead 0201</description>
<gates>
<gate name="G$1" symbol="FERRITE" x="0" y="0"/>
</gates>
<devices>
<device name="" package="L0201">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="FB0402" prefix="FB" uservalue="yes">
<description>Ferrite bead 0402</description>
<gates>
<gate name="G$1" symbol="FERRITE" x="0" y="0"/>
</gates>
<devices>
<device name="" package="L0402">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="L_FNR3015" prefix="L" uservalue="yes">
<description>Shielded power inductor 3.0x3.0x1.5 mm (Changjiang FNR3015S)</description>
<gates>
<gate name="G$1" symbol="L" x="0" y="0"/>
</gates>
<devices>
<device name="" package="L_FNR3015S">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="L_NR4018" prefix="L" uservalue="yes">
<description>Shielded power inductor 4.0x4.0 mm, 1.8 mm high (Taiyo Yuden NR / NRS 40xx land pattern)</description>
<gates>
<gate name="G$1" symbol="L" x="0" y="0"/>
</gates>
<devices>
<device name="" package="L_NR40XX">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="L_2520" prefix="L" uservalue="yes">
<description>Power inductor 2.5x2.0 mm; footprint of the previous board (FTC252012S)</description>
<gates>
<gate name="G$1" symbol="L" x="0" y="0"/>
</gates>
<devices>
<device name="" package="IND-SMD_L2.5-W2.0">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PTC0603" prefix="F" uservalue="yes">
<description>Resettable fuse 0603</description>
<gates>
<gate name="G$1" symbol="FUSE" x="0" y="0"/>
</gates>
<devices>
<device name="" package="FUSE0603">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="D_SCHOTTKY_SOD123" prefix="D" uservalue="yes">
<description>Schottky diode SOD-123 (pad 1 = cathode)</description>
<gates>
<gate name="G$1" symbol="SCHOTTKY" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOD-123">
<connects>
<connect gate="G$1" pin="A" pad="2"/>
<connect gate="G$1" pin="C" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="D_SCHOTTKY_SOD123F" prefix="D" uservalue="yes">
<description>Schottky diode SOD-123F / PMDU (pad 1 = cathode)</description>
<gates>
<gate name="G$1" symbol="SCHOTTKY" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOD-123F">
<connects>
<connect gate="G$1" pin="A" pad="2"/>
<connect gate="G$1" pin="C" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="D_SOD323" prefix="D" uservalue="yes">
<description>Switching diode SOD-323 (pad 1 = cathode)</description>
<gates>
<gate name="G$1" symbol="DIODE" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOD-323">
<connects>
<connect gate="G$1" pin="A" pad="2"/>
<connect gate="G$1" pin="C" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="D_DUAL_CC_SOT23" prefix="D" uservalue="yes">
<description>Dual Schottky, common cathode, SOT-23 (1 = A1, 2 = A2, 3 = K)</description>
<gates>
<gate name="G$1" symbol="DIODE_DUAL_CC" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23">
<connects>
<connect gate="G$1" pin="A1" pad="1"/>
<connect gate="G$1" pin="A2" pad="2"/>
<connect gate="G$1" pin="K" pad="3"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="NMOS_SOT23" prefix="Q" uservalue="yes">
<description>N-MOSFET SOT-23 (1 = G, 2 = S, 3 = D)</description>
<gates>
<gate name="G$1" symbol="NMOS" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PMOS_SOT23" prefix="Q" uservalue="yes">
<description>P-MOSFET SOT-23 (1 = G, 2 = S, 3 = D)</description>
<gates>
<gate name="G$1" symbol="PMOS" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="NMOS_SOT323" prefix="Q" uservalue="yes">
<description>N-MOSFET SOT-323 (1 = G, 2 = S, 3 = D)</description>
<gates>
<gate name="G$1" symbol="NMOS" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-323">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PMOS_SOT23_GU" prefix="Q" uservalue="yes">
<description>P-MOSFET SOT-23, pass-transistor symbol, gate up</description>
<gates>
<gate name="G$1" symbol="PMOS_PASS_GU" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PMOS_SOT23_SD" prefix="Q" uservalue="yes">
<description>P-MOSFET SOT-23, drawn with the source at the bottom</description>
<gates>
<gate name="G$1" symbol="PMOS_SOURCE_DOWN" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PMOS_SOT23_GDM" prefix="Q" uservalue="yes">
<description>P-MOSFET SOT-23, pass-transistor symbol, gate down, source on the left</description>
<gates>
<gate name="G$1" symbol="PMOS_PASS_GDM" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="NPN_SOT23" prefix="Q" uservalue="yes">
<description>NPN SOT-23 (1 = B, 2 = E, 3 = C)</description>
<gates>
<gate name="G$1" symbol="NPN" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23">
<connects>
<connect gate="G$1" pin="B" pad="1"/>
<connect gate="G$1" pin="C" pad="3"/>
<connect gate="G$1" pin="E" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SW_TS1088" prefix="SW" uservalue="yes">
<description>Tactile switch XUNPU TS-1088, 3.9x3.0 mm</description>
<gates>
<gate name="G$1" symbol="SW_PUSH" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SW_TS-1088">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SW_EVPAKE31A" prefix="SW" uservalue="yes">
<description>Panasonic EVP-AKE31A side-operated (90 degree) light touch switch; footprint of the previous board. Pads 3, 4, 5 are mechanical and unconnected, as on the previous board.</description>
<gates>
<gate name="G$1" symbol="SW_PUSH" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SW_EVP-AKE31A_PAN">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="XTAL_2016" prefix="Y" uservalue="yes">
<description>Crystal 2.0x1.6 mm, 4 pads (1, 3 = crystal; 2, 4 = case/GND)</description>
<gates>
<gate name="G$1" symbol="XTAL_GND" x="0" y="0"/>
</gates>
<devices>
<device name="" package="XTAL_2016-4">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="3"/>
<connect gate="G$1" pin="GND" pad="2 4"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="XTAL_2012" prefix="Y" uservalue="yes">
<description>Crystal 2.0x1.2 mm, 2 pads</description>
<gates>
<gate name="G$1" symbol="XTAL" x="0" y="0"/>
</gates>
<devices>
<device name="" package="XTAL_2012-2">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TESTPAD" prefix="TP" uservalue="yes">
<description>Test pad 1.0 mm</description>
<gates>
<gate name="G$1" symbol="TESTPAD" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TP_D1.0">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TESTPAD_2MM" prefix="TP" uservalue="yes">
<description>Solder pad 2.0 mm, as the test pads of the previous board (3V3, GND, SCL, SDA for an add-on board)</description>
<gates>
<gate name="G$1" symbol="TESTPAD" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TP_D2.0">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="WIREPAD" prefix="J" uservalue="yes">
<description>Solder pad 2.0x2.0 mm for a wire</description>
<gates>
<gate name="G$1" symbol="WIREPAD" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PAD_2.0X2.0">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="ANT_2450AT18D" prefix="AE" uservalue="yes">
<description>Johanson 2450AT18D0100002E 2.4 GHz chip antenna</description>
<gates>
<gate name="G$1" symbol="ANTENNA" x="0" y="0"/>
</gates>
<devices>
<device name="" package="ANT_2450AT18D0100">
<connects>
<connect gate="G$1" pin="FEED" pad="1"/>
<connect gate="G$1" pin="GND" pad="2 3 4"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="NRF54L15_QFAA" prefix="U" uservalue="yes">
<description>Nordic nRF54L15-QFAA (pin compatible: nRF54L10-QFAA, nRF54L05-QFAA)</description>
<gates>
<gate name="G$1" symbol="NRF54L15_QFAA" x="0" y="0"/>
</gates>
<devices>
<device name="" package="QFN48_6X6_NRF54L">
<connects>
<connect gate="G$1" pin="ANT" pad="31"/>
<connect gate="G$1" pin="DCC" pad="46"/>
<connect gate="G$1" pin="DECA" pad="43"/>
<connect gate="G$1" pin="DECD" pad="45"/>
<connect gate="G$1" pin="DECRF" pad="33"/>
<connect gate="G$1" pin="NRESET" pad="30"/>
<connect gate="G$1" pin="P0.00" pad="23"/>
<connect gate="G$1" pin="P0.01" pad="24"/>
<connect gate="G$1" pin="P0.02" pad="27"/>
<connect gate="G$1" pin="P0.03" pad="28"/>
<connect gate="G$1" pin="P0.04" pad="29"/>
<connect gate="G$1" pin="P1.00/XL1" pad="1"/>
<connect gate="G$1" pin="P1.01/XL2" pad="2"/>
<connect gate="G$1" pin="P1.02/NFC1" pad="3"/>
<connect gate="G$1" pin="P1.03/NFC2" pad="4"/>
<connect gate="G$1" pin="P1.04/AIN0" pad="5"/>
<connect gate="G$1" pin="P1.05/AIN1" pad="6"/>
<connect gate="G$1" pin="P1.06/AIN2" pad="7"/>
<connect gate="G$1" pin="P1.07/AIN3" pad="8"/>
<connect gate="G$1" pin="P1.08" pad="9"/>
<connect gate="G$1" pin="P1.09" pad="37"/>
<connect gate="G$1" pin="P1.10" pad="38"/>
<connect gate="G$1" pin="P1.11/AIN4" pad="39"/>
<connect gate="G$1" pin="P1.12/AIN5" pad="40"/>
<connect gate="G$1" pin="P1.13/AIN6" pad="41"/>
<connect gate="G$1" pin="P1.14/AIN7" pad="42"/>
<connect gate="G$1" pin="P2.00" pad="11"/>
<connect gate="G$1" pin="P2.01" pad="12"/>
<connect gate="G$1" pin="P2.02" pad="13"/>
<connect gate="G$1" pin="P2.03" pad="14"/>
<connect gate="G$1" pin="P2.04" pad="15"/>
<connect gate="G$1" pin="P2.05" pad="16"/>
<connect gate="G$1" pin="P2.06" pad="17"/>
<connect gate="G$1" pin="P2.07/SWO" pad="18"/>
<connect gate="G$1" pin="P2.08" pad="19"/>
<connect gate="G$1" pin="P2.09" pad="20"/>
<connect gate="G$1" pin="P2.10" pad="21"/>
<connect gate="G$1" pin="SWDCLK" pad="26"/>
<connect gate="G$1" pin="SWDIO" pad="25"/>
<connect gate="G$1" pin="VDD" pad="10 22 36 47 48"/>
<connect gate="G$1" pin="VSS" pad="44 49"/>
<connect gate="G$1" pin="VSS_PA" pad="32"/>
<connect gate="G$1" pin="XC1" pad="34"/>
<connect gate="G$1" pin="XC2" pad="35"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SPV1050" prefix="U" uservalue="yes">
<description>ST SPV1050 energy harvester / battery charger (pad 17 = NC)</description>
<gates>
<gate name="G$1" symbol="SPV1050" x="0" y="0"/>
</gates>
<devices>
<device name="" package="VFQFPN20_3X3_SPV1050">
<connects>
<connect gate="G$1" pin="BATT" pad="14"/>
<connect gate="G$1" pin="BATT_CHG" pad="7"/>
<connect gate="G$1" pin="BATT_CONN" pad="8"/>
<connect gate="G$1" pin="CONF" pad="13"/>
<connect gate="G$1" pin="EOC" pad="9"/>
<connect gate="G$1" pin="GND" pad="4 18 EP"/>
<connect gate="G$1" pin="IN_HV" pad="20"/>
<connect gate="G$1" pin="IN_LV" pad="16"/>
<connect gate="G$1" pin="LDO1" pad="11"/>
<connect gate="G$1" pin="LDO1_EN" pad="5"/>
<connect gate="G$1" pin="LDO2" pad="12"/>
<connect gate="G$1" pin="LDO2_EN" pad="6"/>
<connect gate="G$1" pin="L_HV" pad="19"/>
<connect gate="G$1" pin="MPP" pad="1"/>
<connect gate="G$1" pin="MPP_REF" pad="3"/>
<connect gate="G$1" pin="MPP_SET" pad="2"/>
<connect gate="G$1" pin="STORE" pad="15"/>
<connect gate="G$1" pin="UVP" pad="10"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CP2102N_QFN24" prefix="U" uservalue="yes">
<description>Silicon Labs CP2102N-A02-GQFN24 USB to UART bridge (pads 10, 16 = NC)</description>
<gates>
<gate name="G$1" symbol="CP2102N_QFN24" x="0" y="0"/>
</gates>
<devices>
<device name="" package="QFN24_4X4_CP2102N">
<connects>
<connect gate="G$1" pin="CTS" pad="18"/>
<connect gate="G$1" pin="D+" pad="3"/>
<connect gate="G$1" pin="D-" pad="4"/>
<connect gate="G$1" pin="DCD" pad="24"/>
<connect gate="G$1" pin="DSR" pad="22"/>
<connect gate="G$1" pin="DTR" pad="23"/>
<connect gate="G$1" pin="GND" pad="2 EP"/>
<connect gate="G$1" pin="GPIO.0" pad="14"/>
<connect gate="G$1" pin="GPIO.1" pad="13"/>
<connect gate="G$1" pin="GPIO.2" pad="12"/>
<connect gate="G$1" pin="GPIO.3" pad="11"/>
<connect gate="G$1" pin="RI/CLK" pad="1"/>
<connect gate="G$1" pin="RSTB" pad="9"/>
<connect gate="G$1" pin="RTS" pad="19"/>
<connect gate="G$1" pin="RXD" pad="20"/>
<connect gate="G$1" pin="SUSPEND" pad="17"/>
<connect gate="G$1" pin="SUSPENDB" pad="15"/>
<connect gate="G$1" pin="TXD" pad="21"/>
<connect gate="G$1" pin="VBUS" pad="8"/>
<connect gate="G$1" pin="VDD" pad="6"/>
<connect gate="G$1" pin="VIO" pad="5"/>
<connect gate="G$1" pin="VREGIN" pad="7"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="RT6160A" prefix="U" uservalue="yes">
<description>Richtek RT6160AWSC buck-boost converter</description>
<gates>
<gate name="G$1" symbol="RT6160A" x="0" y="0"/>
</gates>
<devices>
<device name="" package="WLCSP15_RT6160A">
<connects>
<connect gate="G$1" pin="AGND" pad="C1"/>
<connect gate="G$1" pin="EN" pad="A1"/>
<connect gate="G$1" pin="PGND" pad="C2 C3"/>
<connect gate="G$1" pin="SCL" pad="D1"/>
<connect gate="G$1" pin="SDA" pad="E1"/>
<connect gate="G$1" pin="SW1" pad="B2 B3"/>
<connect gate="G$1" pin="SW2" pad="D2 D3"/>
<connect gate="G$1" pin="VIN" pad="A2 A3"/>
<connect gate="G$1" pin="VOUT" pad="E2 E3"/>
<connect gate="G$1" pin="VSEL" pad="B1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TPL5111" prefix="U" uservalue="yes">
<description>TI TPL5111 nano-power system timer (SOT-23-THIN DDC)</description>
<gates>
<gate name="G$1" symbol="TPL5111" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TSOT-23-6">
<connects>
<connect gate="G$1" pin="DELAY/M_DRV" pad="3"/>
<connect gate="G$1" pin="DONE" pad="4"/>
<connect gate="G$1" pin="DRVN" pad="5"/>
<connect gate="G$1" pin="EN/ONE_SHOT" pad="6"/>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="VDD" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="USBLC6-2SC6" prefix="U" uservalue="yes">
<description>ST USBLC6-2SC6 USB ESD protection</description>
<gates>
<gate name="G$1" symbol="USBLC6-2SC6" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23-6">
<connects>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="IO1" pad="1 6"/>
<connect gate="G$1" pin="IO2" pad="3 4"/>
<connect gate="G$1" pin="VBUS" pad="5"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SN74LVC1T45" prefix="U" uservalue="yes">
<description>TI SN74LVC1T45 single-bit dual-supply transceiver; both ports are high impedance when either supply is at 0 V (VCC isolation). DIR (referenced to VCCA): high = A to B, low = B to A.</description>
<gates>
<gate name="G$1" symbol="SN74LVC1T45" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT-23-6">
<connects>
<connect gate="G$1" pin="A" pad="3"/>
<connect gate="G$1" pin="B" pad="4"/>
<connect gate="G$1" pin="DIR" pad="5"/>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="VCCA" pad="1"/>
<connect gate="G$1" pin="VCCB" pad="6"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="FRAM_SPI_SOIC8" prefix="U" uservalue="yes">
<description>SPI FRAM in SOIC-8 / SOP-8 150 mil. RAMXEED MB85RS256B and Infineon FM25W256 share this pinout.</description>
<gates>
<gate name="G$1" symbol="FRAM_SPI" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOIC-8">
<connects>
<connect gate="G$1" pin="CS_N" pad="1"/>
<connect gate="G$1" pin="HOLD_N" pad="7"/>
<connect gate="G$1" pin="SCK" pad="6"/>
<connect gate="G$1" pin="SI" pad="5"/>
<connect gate="G$1" pin="SO" pad="2"/>
<connect gate="G$1" pin="VDD" pad="8"/>
<connect gate="G$1" pin="VSS" pad="4"/>
<connect gate="G$1" pin="WP_N" pad="3"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="USB_C_GT-USB-7047A" prefix="J" uservalue="yes">
<description>USB Type-C receptacle, 16 pin, G-Switch GT-USB-7047A; footprint of the previous board (UN_1, UN_2 are the locating pegs)</description>
<gates>
<gate name="G$1" symbol="USB_C_16P" x="0" y="0"/>
</gates>
<devices>
<device name="" package="USB-C-SMD_GT-USB-7047A">
<connects>
<connect gate="G$1" pin="CC1" pad="A5"/>
<connect gate="G$1" pin="CC2" pad="B5"/>
<connect gate="G$1" pin="D+" pad="A6 B6"/>
<connect gate="G$1" pin="D-" pad="A7 B7"/>
<connect gate="G$1" pin="GND" pad="A1B12 B1A12"/>
<connect gate="G$1" pin="SBU1" pad="A8"/>
<connect gate="G$1" pin="SBU2" pad="B8"/>
<connect gate="G$1" pin="SHIELD" pad="1 2 3 4"/>
<connect gate="G$1" pin="VBUS" pad="A4B9 B4A9"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="EPD_FPC24" prefix="J" uservalue="yes">
<description>24-pin 0.5 mm FPC connector, Hirose FH34SRJ-24S-0.5SH, top and bottom contacts, 1.0 mm high; footprint and pin numbering of the previous board. Pin names are the Waveshare 4.2inch e-Paper (SSD1683) panel signals.</description>
<gates>
<gate name="G$1" symbol="EPD_FPC24" x="0" y="0"/>
</gates>
<devices>
<device name="" package="FH34SRJ24S05SH99">
<connects>
<connect gate="G$1" pin="BS1" pad="8"/>
<connect gate="G$1" pin="BUSY" pad="9"/>
<connect gate="G$1" pin="CS_N" pad="12"/>
<connect gate="G$1" pin="DC" pad="11"/>
<connect gate="G$1" pin="GDR" pad="2"/>
<connect gate="G$1" pin="MP" pad="MP1 MP2"/>
<connect gate="G$1" pin="NC1" pad="1"/>
<connect gate="G$1" pin="NC4" pad="4"/>
<connect gate="G$1" pin="RESE" pad="3"/>
<connect gate="G$1" pin="RES_N" pad="10"/>
<connect gate="G$1" pin="SCL" pad="13"/>
<connect gate="G$1" pin="SDA" pad="14"/>
<connect gate="G$1" pin="TSCL" pad="6"/>
<connect gate="G$1" pin="TSDA" pad="7"/>
<connect gate="G$1" pin="VCI" pad="16"/>
<connect gate="G$1" pin="VCOM" pad="24"/>
<connect gate="G$1" pin="VDD" pad="18"/>
<connect gate="G$1" pin="VDDIO" pad="15"/>
<connect gate="G$1" pin="VGH" pad="21"/>
<connect gate="G$1" pin="VGL" pad="23"/>
<connect gate="G$1" pin="VPP" pad="19"/>
<connect gate="G$1" pin="VSH1" pad="20"/>
<connect gate="G$1" pin="VSH2" pad="5"/>
<connect gate="G$1" pin="VSL" pad="22"/>
<connect gate="G$1" pin="VSS" pad="17"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TC2030-NL" prefix="J" uservalue="yes">
<description>Tag-Connect TC2030-NL 6-pin pogo footprint, Cortex SWD pinout (no part fitted)</description>
<gates>
<gate name="G$1" symbol="TC2030-NL" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TC2030-NL">
<connects>
<connect gate="G$1" pin="GND" pad="5"/>
<connect gate="G$1" pin="NRESET" pad="3"/>
<connect gate="G$1" pin="SWCLK" pad="4"/>
<connect gate="G$1" pin="SWDIO" pad="2"/>
<connect gate="G$1" pin="SWO" pad="6"/>
<connect gate="G$1" pin="VTREF" pad="1"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="GND" prefix="SUP">
<gates>
<gate name="G$1" symbol="SUP_GND" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="3V3" prefix="SUP">
<gates>
<gate name="G$1" symbol="SUP_3V3" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="VBAT" prefix="SUP">
<gates>
<gate name="G$1" symbol="SUP_VBAT" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="VBUS" prefix="SUP">
<gates>
<gate name="G$1" symbol="SUP_VBUS" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="solar_eink_rev_i" urn="urn:adsk.wipprod:fs.file:vf.0WpV3C_zQ66WGPuKk6GK0w">
<packages>
<package name="DFN4_1.5X1.5_SHT4X" library_version="1">
<description>Converted from KiCad footprint Sensor_Humidity:Sensirion_DFN-4_1.5x1.5mm_P0.8mm_SHT4x_NoCentralPad</description>
<smd name="1" x="-0.7" y="0.4" dx="0.5" dy="0.3" layer="1"/>
<smd name="2" x="-0.7" y="-0.4" dx="0.5" dy="0.3" layer="1"/>
<smd name="3" x="0.7" y="-0.4" dx="0.5" dy="0.3" layer="1"/>
<smd name="4" x="0.7" y="0.4" dx="0.5" dy="0.3" layer="1"/>
<wire x1="-0.75" y1="0.86" x2="0.75" y2="0.86" width="0.127" layer="21"/>
<wire x1="-0.75" y1="-0.86" x2="0.75" y2="-0.86" width="0.127" layer="21"/>
<wire x1="-0.75" y1="0.375" x2="-0.375" y2="0.75" width="0.127" layer="51"/>
<wire x1="-0.75" y1="-0.75" x2="-0.75" y2="0.375" width="0.127" layer="51"/>
<wire x1="-0.375" y1="0.75" x2="0.75" y2="0.75" width="0.127" layer="51"/>
<wire x1="0.75" y1="0.75" x2="0.75" y2="-0.75" width="0.127" layer="51"/>
<wire x1="0.75" y1="-0.75" x2="-0.75" y2="-0.75" width="0.127" layer="51"/>
<text x="0" y="1" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="SON8_RV-3028-C7" library_version="1">
<description>Converted from KiCad footprint Package_SON:MicroCrystal_C7_SON-8_1.5x3.2mm_P0.9mm</description>
<smd name="1" x="-0.65" y="1.35" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<smd name="2" x="-0.65" y="0.45" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<smd name="3" x="-0.65" y="-0.45" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<smd name="4" x="-0.65" y="-1.35" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<smd name="5" x="0.65" y="-1.35" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<smd name="6" x="0.65" y="-0.45" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<smd name="7" x="0.65" y="0.45" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<smd name="8" x="0.65" y="1.35" dx="0.95" dy="0.65" layer="1" roundness="50"/>
<wire x1="-0.86" y1="1.935" x2="0.86" y2="1.935" width="0.127" layer="21"/>
<wire x1="0.86" y1="-1.935" x2="-0.86" y2="-1.935" width="0.127" layer="21"/>
<text x="0" y="1.95" size="0.8" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.95" size="0.8" layer="27" align="top-center">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="SHT4X" library_version="1">
<wire x1="-7.62" y1="2.54" x2="7.62" y2="2.54" width="0.254" layer="94"/>
<wire x1="7.62" y1="2.54" x2="7.62" y2="-7.62" width="0.254" layer="94"/>
<wire x1="7.62" y1="-7.62" x2="-7.62" y2="-7.62" width="0.254" layer="94"/>
<wire x1="-7.62" y1="-7.62" x2="-7.62" y2="2.54" width="0.254" layer="94"/>
<text x="-7.62" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-7.62" y="-8.382" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VDD" x="-10.16" y="0" length="short" direction="pas"/>
<pin name="VSS" x="-10.16" y="-5.08" length="short" direction="pas"/>
<pin name="SCL" x="10.16" y="0" length="short" direction="pas" rot="R180"/>
<pin name="SDA" x="10.16" y="-2.54" length="short" direction="pas" rot="R180"/>
</symbol>
<symbol name="RV-3032-C7" library_version="1">
<wire x1="-10.16" y1="2.54" x2="10.16" y2="2.54" width="0.254" layer="94"/>
<wire x1="10.16" y1="2.54" x2="10.16" y2="-17.78" width="0.254" layer="94"/>
<wire x1="10.16" y1="-17.78" x2="-10.16" y2="-17.78" width="0.254" layer="94"/>
<wire x1="-10.16" y1="-17.78" x2="-10.16" y2="2.54" width="0.254" layer="94"/>
<text x="-10.16" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<text x="-10.16" y="-18.542" size="1.778" layer="96" align="top-left">&gt;VALUE</text>
<pin name="VDD" x="-12.7" y="0" length="short" direction="pas"/>
<pin name="EVI" x="-12.7" y="-5.08" length="short" direction="pas"/>
<pin name="VSS" x="-12.7" y="-10.16" length="short" direction="pas"/>
<pin name="SCL" x="12.7" y="0" length="short" direction="pas" rot="R180"/>
<pin name="SDA" x="12.7" y="-2.54" length="short" direction="pas" rot="R180"/>
<pin name="INT" x="12.7" y="-7.62" length="short" direction="pas" rot="R180"/>
<pin name="CLKOUT" x="12.7" y="-10.16" length="short" direction="pas" rot="R180"/>
<pin name="VBACKUP" x="12.7" y="-15.24" length="short" direction="pas" rot="R180"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="SHT4X" prefix="U" uservalue="yes" library_version="1">
<description>Sensirion SHT4x humidity / temperature sensor, DFN-4 1.5x1.5 mm, I2C 0x44 (SHT41-AD1B). Die pad is not connected and must not be soldered: no copper under the sensor except the four pads.</description>
<gates>
<gate name="G$1" symbol="SHT4X" x="0" y="0"/>
</gates>
<devices>
<device name="" package="DFN4_1.5X1.5_SHT4X">
<connects>
<connect gate="G$1" pin="SCL" pad="2"/>
<connect gate="G$1" pin="SDA" pad="1"/>
<connect gate="G$1" pin="VDD" pad="3"/>
<connect gate="G$1" pin="VSS" pad="4"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="RV-3032-C7" prefix="U" uservalue="yes" library_version="1">
<description>Micro Crystal RV-3032-C7 DTCXO real-time clock, I2C 0x51 (C7 package, same land pattern as RV-3028-C7, different pin order: 1 VBACKUP, 2 SDA, 3 INT, 4 EVI, 5 VSS, 6 VDD, 7 CLKOUT, 8 SCL)</description>
<gates>
<gate name="G$1" symbol="RV-3032-C7" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SON8_RV-3028-C7">
<connects>
<connect gate="G$1" pin="CLKOUT" pad="7"/>
<connect gate="G$1" pin="EVI" pad="4"/>
<connect gate="G$1" pin="INT" pad="3"/>
<connect gate="G$1" pin="SCL" pad="8"/>
<connect gate="G$1" pin="SDA" pad="2"/>
<connect gate="G$1" pin="VBACKUP" pad="1"/>
<connect gate="G$1" pin="VDD" pad="6"/>
<connect gate="G$1" pin="VSS" pad="5"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes>
</attributes>
<variantdefs>
</variantdefs>
<classes>
<class number="0" name="default" width="0.15" drill="0">
</class>
<class number="1" name="power" width="0.4" drill="0">
</class>
</classes>
<parts>
<part name="U1" library="solar_eink" deviceset="NRF54L15_QFAA" device="" value="nRF54L15-QFAA">
<attribute name="MPN" value="nRF54L15-QFAA-R7"/>
</part>
<part name="C1" library="solar_eink" deviceset="C0402" device="" value="10u/6.3V">
<attribute name="LCSC" value="C15525"/>
<attribute name="MPN" value="CL05A106MQ5NUNC"/>
</part>
<part name="SUP1" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C2" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP2" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C3" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP3" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C4" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP4" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C5" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP5" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP6" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="L1" library="solar_eink" deviceset="L0603" device="" value="4.7uH">
<attribute name="LCSC" value="C76799"/>
<attribute name="MPN" value="MLZ1608M4R7WT000"/>
</part>
<part name="C6" library="solar_eink" deviceset="C0402" device="" value="2.2u/6.3V">
<attribute name="LCSC" value="C12530"/>
<attribute name="MPN" value="CL05A225MQ5NSNC"/>
</part>
<part name="SUP7" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="FB1" library="solar_eink" deviceset="FB0402" device="" value="120R@100MHz">
<attribute name="LCSC" value="C85812"/>
<attribute name="MPN" value="BLM15AG121SN1D"/>
</part>
<part name="C7" library="solar_eink" deviceset="C0402" device="" value="2.2u/6.3V">
<attribute name="LCSC" value="C12530"/>
<attribute name="MPN" value="CL05A225MQ5NSNC"/>
</part>
<part name="SUP8" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C8" library="solar_eink" deviceset="C0402" device="" value="10n">
<attribute name="LCSC" value="C15195"/>
<attribute name="MPN" value="CL05B103KB5NNNC"/>
</part>
<part name="SUP9" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C9" library="solar_eink" deviceset="C0402" device="" value="2.2n">
<attribute name="LCSC" value="C84703"/>
<attribute name="MPN" value="CL05B222KB5NNNC"/>
</part>
<part name="SUP10" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Y1" library="solar_eink" deviceset="XTAL_2016" device="" value="32MHz">
<attribute name="LCSC" value="C5441424"/>
<attribute name="MPN" value="NX2016SA-32MHZ-EXS00A-CS06654"/>
</part>
<part name="SUP11" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Y2" library="solar_eink" deviceset="XTAL_2012" device="" value="32.768kHz">
<attribute name="LCSC" value="C96341"/>
<attribute name="MPN" value="X1A0000610008"/>
</part>
<part name="C10" library="solar_eink" deviceset="C0402" device="" value="3.9p">
<attribute name="LCSC" value="C48151"/>
<attribute name="MPN" value="CL05C3R9CB5NNNC"/>
</part>
<part name="SUP12" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R1" library="solar_eink" deviceset="R0402" device="" value="1k">
<attribute name="LCSC" value="C11702"/>
<attribute name="MPN" value="0402WGF1001TCE"/>
</part>
<part name="SUP13" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="L2" library="solar_eink" deviceset="L0201" device="" value="2.7nH">
<attribute name="LCSC" value="C7216765"/>
<attribute name="MPN" value="LQP03HQ2N7B02D"/>
</part>
<part name="C11" library="solar_eink" deviceset="C0201" device="" value="1.5p">
<attribute name="LCSC" value="C435397"/>
<attribute name="MPN" value="GJM0335C1E1R5WB01D"/>
</part>
<part name="SUP14" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="L3" library="solar_eink" deviceset="L0201" device="" value="3.5nH">
<attribute name="LCSC" value="C3911055"/>
<attribute name="MPN" value="LQP03HQ3N5B02D"/>
</part>
<part name="C12" library="solar_eink" deviceset="C0201" device="" value="2.0p">
<attribute name="LCSC" value="C668326"/>
<attribute name="MPN" value="GJM0335C1E2R0WB01D"/>
</part>
<part name="SUP15" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="L4" library="solar_eink" deviceset="L0201" device="" value="3.5nH">
<attribute name="LCSC" value="C3911055"/>
<attribute name="MPN" value="LQP03HQ3N5B02D"/>
</part>
<part name="C13" library="solar_eink" deviceset="C0201" device="" value="0.3p">
<attribute name="LCSC" value="C76927"/>
<attribute name="MPN" value="GRM0335C1HR30BA01D"/>
</part>
<part name="SUP16" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C14" library="solar_eink" deviceset="C0402" device="" value="DNP"/>
<part name="SUP17" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R2" library="solar_eink" deviceset="R0402" device="" value="0R">
<attribute name="LCSC" value="C17168"/>
<attribute name="MPN" value="0402WGF0000TCE"/>
</part>
<part name="C15" library="solar_eink" deviceset="C0402" device="" value="DNP"/>
<part name="SUP18" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="AE1" library="solar_eink" deviceset="ANT_2450AT18D" device="" value="2450AT18D">
<attribute name="LCSC" value="C17410360"/>
<attribute name="MPN" value="2450AT18D0100002E"/>
</part>
<part name="SUP19" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="J2" library="solar_eink" deviceset="EPD_FPC24" device="" value="FH34SRJ-24S-0.5SH">
<attribute name="LCSC" value="C324726"/>
<attribute name="MPN" value="FH34SRJ-24S-0.5SH(50)"/>
</part>
<part name="SUP20" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP21" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP22" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C16" library="solar_eink" deviceset="C0402" device="" value="4.7u/10V">
<attribute name="LCSC" value="C23733"/>
<attribute name="MPN" value="CL05A475MP5NRNC"/>
</part>
<part name="SUP23" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C17" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP24" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP25" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="SUP26" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="C18" library="solar_eink" deviceset="C0402" device="" value="4.7u/10V">
<attribute name="LCSC" value="C23733"/>
<attribute name="MPN" value="CL05A475MP5NRNC"/>
</part>
<part name="SUP27" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="L5" library="solar_eink" deviceset="L_NR4018" device="" value="68uH">
<attribute name="LCSC" value="C222887"/>
<attribute name="MPN" value="NRS4018T680MDGJ"/>
</part>
<part name="Q1" library="solar_eink" deviceset="NMOS_SOT323" device="" value="Si1308EDL">
<attribute name="LCSC" value="C469327"/>
<attribute name="MPN" value="SI1308EDL-T1-GE3"/>
</part>
<part name="R3" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="SUP28" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R4" library="solar_eink" deviceset="R0805" device="" value="3R">
<attribute name="LCSC" value="C17660"/>
<attribute name="MPN" value="0805W8F300KT5E"/>
</part>
<part name="SUP29" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="D1" library="solar_eink" deviceset="D_SCHOTTKY_SOD123" device="" value="MBR0530">
<attribute name="LCSC" value="C82046"/>
<attribute name="MPN" value="MBR0530T1G"/>
</part>
<part name="C19" library="solar_eink" deviceset="C0603" device="" value="1u/50V">
<attribute name="LCSC" value="C15849"/>
<attribute name="MPN" value="CL10A105KB8NNNC"/>
</part>
<part name="SUP30" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C20" library="solar_eink" deviceset="C0805" device="" value="4.7u/50V">
<attribute name="LCSC" value="C98192"/>
<attribute name="MPN" value="CL21A475KBQNNNE"/>
</part>
<part name="D2" library="solar_eink" deviceset="D_SCHOTTKY_SOD123" device="" value="MBR0530">
<attribute name="LCSC" value="C82046"/>
<attribute name="MPN" value="MBR0530T1G"/>
</part>
<part name="SUP31" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="D3" library="solar_eink" deviceset="D_SCHOTTKY_SOD123" device="" value="MBR0530">
<attribute name="LCSC" value="C82046"/>
<attribute name="MPN" value="MBR0530T1G"/>
</part>
<part name="C21" library="solar_eink" deviceset="C0603" device="" value="1u/50V">
<attribute name="LCSC" value="C15849"/>
<attribute name="MPN" value="CL10A105KB8NNNC"/>
</part>
<part name="SUP32" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C22" library="solar_eink" deviceset="C0603" device="" value="1u/50V">
<attribute name="LCSC" value="C15849"/>
<attribute name="MPN" value="CL10A105KB8NNNC"/>
</part>
<part name="SUP33" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C23" library="solar_eink" deviceset="C0603" device="" value="1u/50V">
<attribute name="LCSC" value="C15849"/>
<attribute name="MPN" value="CL10A105KB8NNNC"/>
</part>
<part name="SUP34" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C24" library="solar_eink" deviceset="C0603" device="" value="1u/50V">
<attribute name="LCSC" value="C15849"/>
<attribute name="MPN" value="CL10A105KB8NNNC"/>
</part>
<part name="SUP35" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C25" library="solar_eink" deviceset="C0603" device="" value="1u/50V">
<attribute name="LCSC" value="C15849"/>
<attribute name="MPN" value="CL10A105KB8NNNC"/>
</part>
<part name="SUP36" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C26" library="solar_eink" deviceset="C0603" device="" value="DNP"/>
<part name="SUP37" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C27" library="solar_eink" deviceset="C0402" device="" value="1u/25V">
<attribute name="LCSC" value="C52923"/>
<attribute name="MPN" value="CL05A105KA5NQNC"/>
</part>
<part name="SUP38" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R47" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP39" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="R48" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP40" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="U11" library="solar_eink" deviceset="FRAM_SPI_SOIC8" device="" value="MB85RS256B">
<attribute name="LCSC" value="C8742"/>
<attribute name="MPN" value="MB85RS256BPNF-G-JNERE1"/>
</part>
<part name="C53" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP41" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R55" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP42" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="SUP43" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="U2" library="solar_eink_rev_i" library_urn="urn:adsk.wipprod:fs.file:vf.0WpV3C_zQ66WGPuKk6GK0w" deviceset="RV-3032-C7" device="" value="RV-3032-C7">
<attribute name="LCSC" value="C5366550"/>
<attribute name="MPN" value="RV-3032-C7-32.768KHZ-2.5PPM-TA-QA"/>
</part>
<part name="C28" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP44" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R5" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="SUP46" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP47" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R6" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP48" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="R50" library="solar_eink" deviceset="R0402" device="" value="1M">
<attribute name="LCSC" value="C26083"/>
<attribute name="MPN" value="0402WGF1004TCE"/>
</part>
<part name="Q18" library="solar_eink" deviceset="PMOS_SOT23_SD" device="" value="AO3401A">
<attribute name="LCSC" value="C15127"/>
<attribute name="MPN" value="AO3401A"/>
</part>
<part name="R51" library="solar_eink" deviceset="R0402" device="" value="1M">
<attribute name="LCSC" value="C26083"/>
<attribute name="MPN" value="0402WGF1004TCE"/>
</part>
<part name="SUP51" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Q21" library="solar_eink" deviceset="NMOS_SOT23" device="" value="AO3400A">
<attribute name="LCSC" value="C20917"/>
<attribute name="MPN" value="AO3400A"/>
</part>
<part name="SUP52" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C52" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="R52" library="solar_eink" deviceset="R0402" device="" value="2M">
<attribute name="LCSC" value="C11512"/>
<attribute name="MPN" value="0402WGF2004TCE"/>
</part>
<part name="SUP53" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Q19" library="solar_eink" deviceset="NMOS_SOT23" device="" value="AO3400A">
<attribute name="LCSC" value="C20917"/>
<attribute name="MPN" value="AO3400A"/>
</part>
<part name="SUP54" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R53" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="Q20" library="solar_eink" deviceset="PMOS_SOT23" device="" value="AO3401A">
<attribute name="LCSC" value="C15127"/>
<attribute name="MPN" value="AO3401A"/>
</part>
<part name="SUP55" library="solar_eink" deviceset="VBAT" device="" value="VBAT"/>
<part name="D14" library="solar_eink" deviceset="D_SOD323" device="" value="1N4148WS">
<attribute name="LCSC" value="C2128"/>
<attribute name="MPN" value="1N4148WS"/>
</part>
<part name="C31" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP56" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C32" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP57" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP58" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="SUP59" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R7" library="solar_eink" deviceset="R0402" device="" value="4.7k">
<attribute name="LCSC" value="C25900"/>
<attribute name="MPN" value="0402WGF4701TCE"/>
</part>
<part name="SUP60" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="R8" library="solar_eink" deviceset="R0402" device="" value="4.7k">
<attribute name="LCSC" value="C25900"/>
<attribute name="MPN" value="0402WGF4701TCE"/>
</part>
<part name="SUP61" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="J1" library="solar_eink" deviceset="USB_C_GT-USB-7047A" device="" value="GT-USB-7047A">
<attribute name="LCSC" value="C963216"/>
<attribute name="MPN" value="GT-USB-7047A"/>
</part>
<part name="F1" library="solar_eink" deviceset="PTC0603" device="" value="0.5A PTC">
<attribute name="LCSC" value="C210357"/>
<attribute name="MPN" value="MF-FSMF050X-2"/>
</part>
<part name="SUP62" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="SUP63" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R9" library="solar_eink" deviceset="R0402" device="" value="5.1k">
<attribute name="LCSC" value="C25905"/>
<attribute name="MPN" value="0402WGF5101TCE"/>
</part>
<part name="SUP64" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R10" library="solar_eink" deviceset="R0402" device="" value="5.1k">
<attribute name="LCSC" value="C25905"/>
<attribute name="MPN" value="0402WGF5101TCE"/>
</part>
<part name="SUP65" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="U4" library="solar_eink" deviceset="USBLC6-2SC6" device="" value="USBLC6-2SC6">
<attribute name="LCSC" value="C7519"/>
<attribute name="MPN" value="USBLC6-2SC6"/>
</part>
<part name="SUP66" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="SUP67" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="U5" library="solar_eink" deviceset="CP2102N_QFN24" device="" value="CP2102N-A02-GQFN24R">
<attribute name="LCSC" value="C969151"/>
<attribute name="MPN" value="CP2102N-A02-GQFN24R"/>
</part>
<part name="SUP68" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="R11" library="solar_eink" deviceset="R0402" device="" value="1k">
<attribute name="LCSC" value="C11702"/>
<attribute name="MPN" value="0402WGF1001TCE"/>
</part>
<part name="SUP69" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="U9" library="solar_eink" deviceset="SN74LVC1T45" device="" value="SN74LVC1T45">
<attribute name="LCSC" value="C7843"/>
<attribute name="MPN" value="SN74LVC1T45DBVR"/>
</part>
<part name="SUP70" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP71" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="R13" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="R54" library="solar_eink" deviceset="R0402" device="" value="4.7k">
<attribute name="LCSC" value="C25900"/>
<attribute name="MPN" value="0402WGF4701TCE"/>
</part>
<part name="U10" library="solar_eink" deviceset="SN74LVC1T45" device="" value="SN74LVC1T45">
<attribute name="LCSC" value="C7843"/>
<attribute name="MPN" value="SN74LVC1T45DBVR"/>
</part>
<part name="R14" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="SUP72" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP73" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP74" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="R49" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP75" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="C33" library="solar_eink" deviceset="C0402" device="" value="4.7u/10V">
<attribute name="LCSC" value="C23733"/>
<attribute name="MPN" value="CL05A475MP5NRNC"/>
</part>
<part name="SUP76" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C34" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP77" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP78" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="C35" library="solar_eink" deviceset="C0402" device="" value="4.7u/10V">
<attribute name="LCSC" value="C23733"/>
<attribute name="MPN" value="CL05A475MP5NRNC"/>
</part>
<part name="SUP79" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C36" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP80" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C48" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP81" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C49" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP82" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R15" library="solar_eink" deviceset="R0402" device="" value="22k">
<attribute name="LCSC" value="C25768"/>
<attribute name="MPN" value="0402WGF2202TCE"/>
</part>
<part name="SUP83" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="R16" library="solar_eink" deviceset="R0402" device="" value="47k">
<attribute name="LCSC" value="C25792"/>
<attribute name="MPN" value="0402WGF4702TCE"/>
</part>
<part name="SUP84" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C50" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP85" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C51" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP86" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP87" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="Q4" library="solar_eink" deviceset="NPN_SOT23" device="" value="MMBT3904">
<attribute name="LCSC" value="C20526"/>
<attribute name="MPN" value="MMBT3904"/>
</part>
<part name="R17" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="D11" library="solar_eink" deviceset="D_SCHOTTKY_SOD123F" device="" value="RB168MM-40">
<attribute name="LCSC" value="C509936"/>
<attribute name="MPN" value="RB168MM-40TR"/>
</part>
<part name="Q5" library="solar_eink" deviceset="NPN_SOT23" device="" value="MMBT3904">
<attribute name="LCSC" value="C20526"/>
<attribute name="MPN" value="MMBT3904"/>
</part>
<part name="R18" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="D12" library="solar_eink" deviceset="D_SCHOTTKY_SOD123F" device="" value="RB168MM-40">
<attribute name="LCSC" value="C509936"/>
<attribute name="MPN" value="RB168MM-40TR"/>
</part>
<part name="J3" library="solar_eink" deviceset="TC2030-NL" device="" value="TC2030-NL">
<attribute name="MPN" value="(PCB footprint only)"/>
</part>
<part name="SUP88" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="SUP89" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SW_RST" library="solar_eink" deviceset="SW_TS1088" device="" value="TS-1088">
<attribute name="LCSC" value="C720477"/>
<attribute name="MPN" value="TS-1088-AR02016"/>
</part>
<part name="SUP90" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C37" library="solar_eink" deviceset="C0402" device="" value="1u/25V">
<attribute name="LCSC" value="C52923"/>
<attribute name="MPN" value="CL05A105KA5NQNC"/>
</part>
<part name="SUP91" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="D13" library="solar_eink" deviceset="D_SCHOTTKY_SOD123F" device="" value="RB168MM-40">
<attribute name="LCSC" value="C509936"/>
<attribute name="MPN" value="RB168MM-40TR"/>
</part>
<part name="SUP92" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SW_BOOT" library="solar_eink" deviceset="SW_TS1088" device="" value="TS-1088">
<attribute name="LCSC" value="C720477"/>
<attribute name="MPN" value="TS-1088-AR02016"/>
</part>
<part name="SUP93" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R19" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="SUP94" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="SUP95" library="solar_eink" deviceset="VBAT" device="" value="VBAT"/>
<part name="SUP96" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="SW_BTN0" library="solar_eink" deviceset="SW_EVPAKE31A" device="" value="EVP-AKE31A">
<attribute name="LCSC" value="C569760"/>
<attribute name="MPN" value="EVPAKE31A"/>
</part>
<part name="R20" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="R21" library="solar_eink" deviceset="R0402" device="" value="470k">
<attribute name="LCSC" value="C25790"/>
<attribute name="MPN" value="0402WGF4703TCE"/>
</part>
<part name="SUP97" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="D4" library="solar_eink" deviceset="D_SOD323" device="" value="1N4148WS">
<attribute name="LCSC" value="C2128"/>
<attribute name="MPN" value="1N4148WS"/>
</part>
<part name="Q12" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP98" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SW_BTN1" library="solar_eink" deviceset="SW_EVPAKE31A" device="" value="EVP-AKE31A">
<attribute name="LCSC" value="C569760"/>
<attribute name="MPN" value="EVPAKE31A"/>
</part>
<part name="R22" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="R23" library="solar_eink" deviceset="R0402" device="" value="470k">
<attribute name="LCSC" value="C25790"/>
<attribute name="MPN" value="0402WGF4703TCE"/>
</part>
<part name="SUP99" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="D5" library="solar_eink" deviceset="D_SOD323" device="" value="1N4148WS">
<attribute name="LCSC" value="C2128"/>
<attribute name="MPN" value="1N4148WS"/>
</part>
<part name="Q13" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP100" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SW_BTN2" library="solar_eink" deviceset="SW_EVPAKE31A" device="" value="EVP-AKE31A">
<attribute name="LCSC" value="C569760"/>
<attribute name="MPN" value="EVPAKE31A"/>
</part>
<part name="R24" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="R25" library="solar_eink" deviceset="R0402" device="" value="470k">
<attribute name="LCSC" value="C25790"/>
<attribute name="MPN" value="0402WGF4703TCE"/>
</part>
<part name="SUP101" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="D6" library="solar_eink" deviceset="D_SOD323" device="" value="1N4148WS">
<attribute name="LCSC" value="C2128"/>
<attribute name="MPN" value="1N4148WS"/>
</part>
<part name="Q14" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP102" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Q6" library="solar_eink" deviceset="PMOS_SOT23" device="" value="AO3401A">
<attribute name="LCSC" value="C15127"/>
<attribute name="MPN" value="AO3401A"/>
</part>
<part name="SUP103" library="solar_eink" deviceset="VBAT" device="" value="VBAT"/>
<part name="R26" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="Q7" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP104" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R27" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP105" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R28" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="C38" library="solar_eink" deviceset="C0402" device="" value="10n">
<attribute name="LCSC" value="C15195"/>
<attribute name="MPN" value="CL05B103KB5NNNC"/>
</part>
<part name="SUP106" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R29" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP107" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="U6" library="solar_eink" deviceset="SPV1050" device="" value="SPV1050TTR">
<attribute name="LCSC" value="C5181469"/>
<attribute name="MPN" value="SPV1050TTR"/>
</part>
<part name="D7" library="solar_eink" deviceset="D_SCHOTTKY_SOD123F" device="" value="RB168MM-40">
<attribute name="LCSC" value="C509936"/>
<attribute name="MPN" value="RB168MM-40TR"/>
</part>
<part name="SUP108" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="D8" library="solar_eink" deviceset="D_SCHOTTKY_SOD123F" device="" value="RB168MM-40">
<attribute name="LCSC" value="C509936"/>
<attribute name="MPN" value="RB168MM-40TR"/>
</part>
<part name="C39" library="solar_eink" deviceset="C0805" device="" value="4.7u/25V">
<attribute name="LCSC" value="C1779"/>
<attribute name="MPN" value="CL21A475KAQNNNE"/>
</part>
<part name="SUP109" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="L6" library="solar_eink" deviceset="L_FNR3015" device="" value="22uH">
<attribute name="LCSC" value="C167761"/>
<attribute name="MPN" value="FNR3015S220MT"/>
</part>
<part name="R30" library="solar_eink" deviceset="R0402" device="" value="10M">
<attribute name="LCSC" value="C26082"/>
<attribute name="MPN" value="0402WGF1005TCE"/>
</part>
<part name="R31" library="solar_eink" deviceset="R0402" device="" value="750k">
<attribute name="LCSC" value="C122545"/>
<attribute name="MPN" value="0402WGF7503TCE"/>
</part>
<part name="R32" library="solar_eink" deviceset="R0402" device="" value="3M">
<attribute name="LCSC" value="C56582"/>
<attribute name="MPN" value="0402WGF3004TCE"/>
</part>
<part name="SUP110" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C40" library="solar_eink" deviceset="C0402" device="" value="10n">
<attribute name="LCSC" value="C15195"/>
<attribute name="MPN" value="CL05B103KB5NNNC"/>
</part>
<part name="SUP111" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP112" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R33" library="solar_eink" deviceset="R0402" device="" value="7.5M">
<attribute name="LCSC" value="C423135"/>
<attribute name="MPN" value="0402WGF7504TCE"/>
</part>
<part name="R34" library="solar_eink" deviceset="R0402" device="" value="2M">
<attribute name="LCSC" value="C11512"/>
<attribute name="MPN" value="0402WGF2004TCE"/>
</part>
<part name="R35" library="solar_eink" deviceset="R0402" device="" value="4.02M">
<attribute name="LCSC" value="C423177"/>
<attribute name="MPN" value="0402WGF4024TCE"/>
</part>
<part name="SUP113" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C41" library="solar_eink" deviceset="C1206" device="" value="47u/10V">
<attribute name="LCSC" value="C96123"/>
<attribute name="MPN" value="CL31A476MPHNNNE"/>
</part>
<part name="SUP114" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="BATT+" library="solar_eink" deviceset="WIREPAD" device=""/>
<part name="C42" library="solar_eink" deviceset="C0402" device="" value="10u/6.3V">
<attribute name="LCSC" value="C15525"/>
<attribute name="MPN" value="CL05A106MQ5NUNC"/>
</part>
<part name="SUP115" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="BATT-" library="solar_eink" deviceset="WIREPAD" device=""/>
<part name="SUP116" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SOLAR+" library="solar_eink" deviceset="WIREPAD" device=""/>
<part name="SOLAR-" library="solar_eink" deviceset="WIREPAD" device=""/>
<part name="SUP117" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R45" library="solar_eink" deviceset="R0402" device="" value="1M">
<attribute name="LCSC" value="C26083"/>
<attribute name="MPN" value="0402WGF1004TCE"/>
</part>
<part name="R46" library="solar_eink" deviceset="R0402" device="" value="1M">
<attribute name="LCSC" value="C26083"/>
<attribute name="MPN" value="0402WGF1004TCE"/>
</part>
<part name="Q15" library="solar_eink" deviceset="PMOS_SOT23_GDM" device="" value="AO3401A">
<attribute name="LCSC" value="C15127"/>
<attribute name="MPN" value="AO3401A"/>
</part>
<part name="Q16" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP118" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Q17" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP119" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="D9" library="solar_eink" deviceset="D_SCHOTTKY_SOD123F" device="" value="RB168MM-40">
<attribute name="LCSC" value="C509936"/>
<attribute name="MPN" value="RB168MM-40TR"/>
</part>
<part name="SUP120" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="Q8" library="solar_eink" deviceset="PMOS_SOT23_GU" device="" value="AO3401A">
<attribute name="LCSC" value="C15127"/>
<attribute name="MPN" value="AO3401A"/>
</part>
<part name="SUP121" library="solar_eink" deviceset="VBAT" device="" value="VBAT"/>
<part name="C43" library="solar_eink" deviceset="C0603" device="" value="22u/6.3V">
<attribute name="LCSC" value="C59461"/>
<attribute name="MPN" value="CL10A226MQ8NRNC"/>
</part>
<part name="SUP122" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C44" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP123" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="U7" library="solar_eink" deviceset="RT6160A" device="" value="RT6160AWSC">
<attribute name="LCSC" value="C7065276"/>
<attribute name="MPN" value="RT6160AWSC"/>
</part>
<part name="SUP124" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP125" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="L7" library="solar_eink" deviceset="L_2520" device="" value="0.47uH">
<attribute name="LCSC" value="C5832368"/>
<attribute name="MPN" value="FTC252012SR47MBCA"/>
</part>
<part name="C45" library="solar_eink" deviceset="C0603" device="" value="22u/6.3V">
<attribute name="LCSC" value="C59461"/>
<attribute name="MPN" value="CL10A226MQ8NRNC"/>
</part>
<part name="SUP126" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="C46" library="solar_eink" deviceset="C0603" device="" value="22u/6.3V">
<attribute name="LCSC" value="C59461"/>
<attribute name="MPN" value="CL10A226MQ8NRNC"/>
</part>
<part name="SUP127" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP128" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="U8" library="solar_eink" deviceset="TPL5111" device="" value="TPL5111DDCR">
<attribute name="LCSC" value="C2870554"/>
<attribute name="MPN" value="TPL5111DDCR"/>
</part>
<part name="C47" library="solar_eink" deviceset="C0402" device="" value="100n">
<attribute name="LCSC" value="C1525"/>
<attribute name="MPN" value="CL05B104KO5NNNC"/>
</part>
<part name="SUP129" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP130" library="solar_eink" deviceset="VBAT" device="" value="VBAT"/>
<part name="R36" library="solar_eink" deviceset="R0402" device="" value="22k">
<attribute name="LCSC" value="C25768"/>
<attribute name="MPN" value="0402WGF2202TCE"/>
</part>
<part name="SUP131" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="SUP132" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="D10" library="solar_eink" deviceset="D_DUAL_CC_SOT23" device="" value="BAT54C">
<attribute name="LCSC" value="C37704"/>
<attribute name="MPN" value="BAT54C,215"/>
</part>
<part name="R37" library="solar_eink" deviceset="R0402" device="" value="1M">
<attribute name="LCSC" value="C26083"/>
<attribute name="MPN" value="0402WGF1004TCE"/>
</part>
<part name="SUP133" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R38" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP134" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R43" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP135" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Q10" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP136" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R44" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="Q11" library="solar_eink" deviceset="PMOS_SOT23" device="" value="AO3401A">
<attribute name="LCSC" value="C15127"/>
<attribute name="MPN" value="AO3401A"/>
</part>
<part name="SUP137" library="solar_eink" deviceset="VBAT" device="" value="VBAT"/>
<part name="R40" library="solar_eink" deviceset="R0402" device="" value="47k">
<attribute name="LCSC" value="C25792"/>
<attribute name="MPN" value="0402WGF4702TCE"/>
</part>
<part name="SUP138" library="solar_eink" deviceset="VBUS" device="" value="VBUS"/>
<part name="R41" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP139" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="Q9" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="SUP140" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R42" library="solar_eink" deviceset="R0402" device="" value="100k">
<attribute name="LCSC" value="C25741"/>
<attribute name="MPN" value="0402WGF1003TCE"/>
</part>
<part name="SUP141" library="solar_eink" deviceset="3V3" device="" value="3V3"/>
<part name="TP1" library="solar_eink" deviceset="TESTPAD_2MM" device=""/>
<part name="TP2" library="solar_eink" deviceset="TESTPAD" device=""/>
<part name="TP3" library="solar_eink" deviceset="TESTPAD" device=""/>
<part name="TP4" library="solar_eink" deviceset="TESTPAD" device=""/>
<part name="TP5" library="solar_eink" deviceset="TESTPAD" device=""/>
<part name="TP6" library="solar_eink" deviceset="TESTPAD" device=""/>
<part name="TP7" library="solar_eink" deviceset="TESTPAD" device=""/>
<part name="TP8" library="solar_eink" deviceset="TESTPAD" device=""/>
<part name="TP9" library="solar_eink" deviceset="TESTPAD_2MM" device=""/>
<part name="TP10" library="solar_eink" deviceset="TESTPAD_2MM" device=""/>
<part name="TP11" library="solar_eink" deviceset="TESTPAD_2MM" device=""/>
<part name="SUP142" library="solar_eink" deviceset="GND" device="" value="GND"/>
<part name="R56" library="solar_eink" deviceset="R0402" device="" value="1k">
<attribute name="LCSC" value="C11702"/>
<attribute name="MPN" value="0402WGF1001TCE"/>
</part>
<part name="C54" library="solar_eink" deviceset="C0603" device="" value="22u/6.3V">
<attribute name="LCSC" value="C59461"/>
<attribute name="MPN" value="CL10A226MQ8NRNC"/>
</part>
<part name="Q22" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="Q23" library="solar_eink" deviceset="NMOS_SOT23" device="" value="2N7002">
<attribute name="LCSC" value="C8545"/>
<attribute name="MPN" value="2N7002"/>
</part>
<part name="R58" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="R59" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="R57" library="solar_eink" deviceset="R0402" device="" value="10k">
<attribute name="LCSC" value="C25744"/>
<attribute name="MPN" value="0402WGF1002TCE"/>
</part>
<part name="U3" library="solar_eink_rev_i" library_urn="urn:adsk.wipprod:fs.file:vf.0WpV3C_zQ66WGPuKk6GK0w" deviceset="SHT4X" device="" value="SHT41-AD1B-R2"/>
</parts>
<sheets>
<sheet>
<plain>
<wire x1="127" y1="284.48" x2="254" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="254" y1="431.8" x2="0" y2="431.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="0" y1="431.8" x2="0" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<text x="2.54" y="429.26" size="3.81" layer="97" align="top-left">nRF54L15 (QFN48)</text>
<text x="5.08" y="320.04" size="1.27" layer="97" align="top-left">Anomaly 100: P1.04-P1.07 and P1.11-P1.14 can short</text>
<text x="5.08" y="317.754" size="1.27" layer="97" align="top-left">together for 10 us at power-up. Only resistor-limited</text>
<text x="5.08" y="315.468" size="1.27" layer="97" align="top-left">signals are on them; P1.12-P1.14 are spare.</text>
<text x="5.08" y="313.182" size="1.27" layer="97" align="top-left">Pin compatible: nRF54L10-QFAA, nRF54L05-QFAA.</text>
<text x="5.08" y="310.896" size="1.27" layer="97" align="top-left">RF filter L/C: Nordic reference values, 0201 parts.</text>
<text x="5.08" y="308.61" size="1.27" layer="97" align="top-left">Layout: C(1.5p) ground only to pin 32 (VSS_PA), top layer;</text>
<text x="5.08" y="306.324" size="1.27" layer="97" align="top-left">pin 32 joins the centre pad only under the IC.</text>
<text x="5.08" y="304.038" size="1.27" layer="97" align="top-left">Antenna pi (0R + 2x DNP): tune on the final board.</text>
<text x="5.08" y="301.752" size="1.27" layer="97" align="top-left">Both crystals use the internal load capacitors.</text>
<wire x1="457.2" y1="431.8" x2="254" y2="431.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="254" y1="431.8" x2="254" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<text x="256.54" y="429.26" size="3.81" layer="97" align="top-left">E-paper connector, panel supply and frame memory</text>
<text x="360.68" y="360.68" size="1.27" layer="97" align="top-left">Waveshare 4.2in e-Paper, SKU 13186</text>
<text x="360.68" y="358.394" size="1.27" layer="97" align="top-left">(SSD1683; BUSY is high while busy).</text>
<text x="360.68" y="356.108" size="1.27" layer="97" align="top-left">Pin 8 BS1 = GND selects 4-wire SPI;</text>
<text x="360.68" y="353.822" size="1.27" layer="97" align="top-left">pins 1, 4, 6, 7 are left open.</text>
<text x="360.68" y="351.536" size="1.27" layer="97" align="top-left">Boost values as on the previous board</text>
<text x="360.68" y="349.25" size="1.27" layer="97" align="top-left">(68 uH, 3 ohm): check the rails at low</text>
<text x="360.68" y="346.964" size="1.27" layer="97" align="top-left">battery. VPP capacitor not fitted.</text>
<text x="360.68" y="344.678" size="1.27" layer="97" align="top-left">J2 has top and bottom contacts.</text>
<text x="355.6" y="302.26" size="1.27" layer="97" align="top-left">U11: 32 kB SPI FRAM, keeps the last frame (15000 bytes)</text>
<text x="355.6" y="299.974" size="1.27" layer="97" align="top-left">so the panel can refresh partially after a cold boot.</text>
<text x="355.6" y="297.688" size="1.27" layer="97" align="top-left">Shares EPD_SCK / EPD_MOSI with the panel; SPI mode 0.</text>
<text x="355.6" y="295.402" size="1.27" layer="97" align="top-left">Firmware: pull P2.04 down; end every write before DONE.</text>
<text x="355.6" y="293.116" size="1.27" layer="97" align="top-left">Drop-in alternative: FM25W256-GTR (LCSC C23520).</text>
<wire x1="650.24" y1="345.44" x2="650.24" y2="431.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="650.24" y1="431.8" x2="457.2" y2="431.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="457.2" y1="431.8" x2="457.2" y2="345.44" width="0.1524" layer="97" style="shortdash"/>
<text x="459.74" y="429.26" size="3.81" layer="97" align="top-left">Real-time clock, backup capacitor, alarm wake</text>
<text x="462.28" y="365.76" size="1.27" layer="97" align="top-left">RV-3032-C7, I2C 0x51. Firmware (once, in EEPROM): enable backup switchover and the trickle charger, switch CLKOUT off.</text>
<text x="462.28" y="363.474" size="1.27" layer="97" align="top-left">CPH3225A: 11 mF, max 3.3 V. INT is pulled up to VBACKUP only, so it also works while 3V3 is off.</text>
<text x="462.28" y="361.188" size="1.27" layer="97" align="top-left">RTC wake: use the alarm interrupt (a level). Its falling edge gives one M_DRV pulse of 0.1 to 0.35 s, which starts the TPL5111</text>
<text x="462.28" y="358.902" size="1.27" layer="97" align="top-left">and restarts its interval. Timer and update interrupts (7.8 ms pulses) are too short to wake. Do not enable the backup-switchover interrupt.</text>
<text x="462.28" y="356.616" size="1.27" layer="97" align="top-left">After an RTC wake: clear the alarm flag, and wait 0.5 s before DONE (DONE is ignored while M_DRV is high). RTC_INT is low while INT is asserted.</text>
<wire x1="457.2" y1="284.48" x2="543.56" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="650.24" y1="284.48" x2="650.24" y2="345.44" width="0.1524" layer="97" style="shortdash"/>
<wire x1="650.24" y1="345.44" x2="457.2" y2="345.44" width="0.1524" layer="97" style="shortdash"/>
<wire x1="457.2" y1="345.44" x2="457.2" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<text x="459.74" y="342.9" size="3.81" layer="97" align="top-left">SHT41 sensor and I2C pull-ups</text>
<text x="637.54" y="342.9" size="1.27" layer="97" align="top-left">I2C bus:</text>
<text x="637.54" y="340.614" size="1.27" layer="97" align="top-left">SHT41 0x44</text>
<text x="637.54" y="338.328" size="1.27" layer="97" align="top-left">RV-3032 0x51</text>
<text x="637.54" y="336.042" size="1.27" layer="97" align="top-left">RT6160A 0x75</text>
<wire x1="0" y1="147.32" x2="127" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="127" y1="284.48" x2="0" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="0" y1="284.48" x2="0" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<text x="2.54" y="281.94" size="3.81" layer="97" align="top-left">USB-C input and ESD protection</text>
<wire x1="218.44" y1="147.32" x2="309.88" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="309.88" y1="284.48" x2="254" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="127" y1="284.48" x2="127" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<text x="129.54" y="281.94" size="3.81" layer="97" align="top-left">USB-UART bridge (bootloader / console)</text>
<text x="132.08" y="170.18" size="1.27" layer="97" align="top-left">CP2102N is bus powered (USB_3V3 = its own regulator): it draws nothing on battery.</text>
<text x="132.08" y="167.894" size="1.27" layer="97" align="top-left">U9 / U10 are high impedance whenever USB_3V3 or 3V3 is off; D11 / D12 block the reverse path.</text>
<text x="132.08" y="165.608" size="1.27" layer="97" align="top-left">RTS low alone = reset; DTR low alone = BOOT (P0.02) low; both low or both high = idle.</text>
<text x="132.08" y="163.322" size="1.27" layer="97" align="top-left">Bootloader entry: RTS low -&gt; RTS high + DTR low -&gt; release DTR (MCUboot serial recovery).</text>
<wire x1="426.72" y1="284.48" x2="309.88" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="309.88" y1="284.48" x2="309.88" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<text x="312.42" y="281.94" size="3.81" layer="97" align="top-left">SWD pogo pads, reset, boot</text>
<text x="314.96" y="198.12" size="1.27" layer="97" align="top-left">J3: Tag-Connect TC2030-NL footprint,</text>
<text x="314.96" y="195.834" size="1.27" layer="97" align="top-left">Cortex SWD pinout (1 VTref, 2 SWDIO,</text>
<text x="314.96" y="193.548" size="1.27" layer="97" align="top-left">3 nRESET, 4 SWCLK, 5 GND, 6 SWO).</text>
<text x="314.96" y="191.262" size="1.27" layer="97" align="top-left">Power the board from USB while</text>
<text x="314.96" y="188.976" size="1.27" layer="97" align="top-left">programming: USB holds 3V3 on.</text>
<text x="314.96" y="186.69" size="1.27" layer="97" align="top-left">C37 goes to 3V3, not to ground: at</text>
<text x="314.96" y="184.404" size="1.27" layer="97" align="top-left">power-up NRESET follows the rail</text>
<text x="314.96" y="182.118" size="1.27" layer="97" align="top-left">(nRF54L15 anomaly 100); after a DTR</text>
<text x="314.96" y="179.832" size="1.27" layer="97" align="top-left">or button reset it stretches the</text>
<text x="314.96" y="177.546" size="1.27" layer="97" align="top-left">release so DTR can pull BOOT low.</text>
<text x="314.96" y="175.26" size="1.27" layer="97" align="top-left">D13 clamps NRESET at ground.</text>
<wire x1="426.72" y1="147.32" x2="543.56" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="457.2" y1="284.48" x2="426.72" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="426.72" y1="284.48" x2="426.72" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<text x="429.26" y="281.94" size="3.81" layer="97" align="top-left">Buttons (wake the timer)</text>
<text x="480.06" y="175.26" size="1.27" layer="97" align="top-left">A press pulls M_DRV high: the</text>
<text x="480.06" y="172.974" size="1.27" layer="97" align="top-left">TPL5111 powers the system up,</text>
<text x="480.06" y="170.688" size="1.27" layer="97" align="top-left">firmware then reads BTNx_N</text>
<text x="480.06" y="168.402" size="1.27" layer="97" align="top-left">(low = pressed).</text>
<wire x1="543.56" y1="147.32" x2="553.72" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="650.24" y1="147.32" x2="650.24" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="650.24" y1="284.48" x2="543.56" y2="284.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="543.56" y1="284.48" x2="543.56" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<text x="546.1" y="281.94" size="3.81" layer="97" align="top-left">Battery voltage sense</text>
<text x="548.64" y="193.04" size="1.27" layer="97" align="top-left">BAT_MEAS_EN high, wait 5 ms, sample:</text>
<text x="548.64" y="190.754" size="1.27" layer="97" align="top-left">VBAT = 2 x V(BAT_ADC).</text>
<text x="548.64" y="188.468" size="1.27" layer="97" align="top-left">Off (and with 3V3 off) the divider</text>
<text x="548.64" y="186.182" size="1.27" layer="97" align="top-left">is disconnected: no sleep drain.</text>
<wire x1="0" y1="0" x2="218.44" y2="0" width="0.1524" layer="97" style="shortdash"/>
<wire x1="218.44" y1="147.32" x2="127" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="0" y1="147.32" x2="0" y2="0" width="0.1524" layer="97" style="shortdash"/>
<text x="2.54" y="144.78" size="3.81" layer="97" align="top-left">Solar / USB charger (SPV1050, buck-boost)</text>
<text x="106.68" y="60.96" size="1.27" layer="97" align="top-left">End of charge = 1.23 V x (R33+R34+R35)/R35 = 4.14 V</text>
<text x="106.68" y="58.674" size="1.27" layer="97" align="top-left">Undervoltage = 1.23 V x (R33+R34+R35)/(R34+R35) = 2.76 V</text>
<text x="106.68" y="56.388" size="1.27" layer="97" align="top-left">MPPT ratio = R32/(R31+R32) = 80 % of open-circuit voltage (R30 on top)</text>
<text x="106.68" y="54.102" size="1.27" layer="97" align="top-left">Buck-boost mode charges at roughly 30 mA from panel or USB.</text>
<text x="106.68" y="51.816" size="1.27" layer="97" align="top-left">USB has priority: Q17 / Q16 / Q15 disconnect the panel while USB_EN is high.</text>
<text x="106.68" y="49.53" size="1.27" layer="97" align="top-left">The system runs from VBAT, not from STORE (7 ohm pass switch).</text>
<text x="106.68" y="47.244" size="1.27" layer="97" align="top-left">CHG_N low = converter running; BATT_CONN_N low = battery connected.</text>
<text x="106.68" y="44.958" size="1.27" layer="97" align="top-left">Battery: protected 1S LiPo, 250 mAh. Panel: 5 V / 230 mA.</text>
<wire x1="218.44" y1="0" x2="396.24" y2="0" width="0.1524" layer="97" style="shortdash"/>
<wire x1="396.24" y1="147.32" x2="309.88" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="218.44" y1="147.32" x2="218.44" y2="0" width="0.1524" layer="97" style="shortdash"/>
<text x="220.98" y="144.78" size="3.81" layer="97" align="top-left">Power path and 3.3 V buck-boost</text>
<text x="223.52" y="66.04" size="1.27" layer="97" align="top-left">VSYS = VBUS - 0.4 V on USB, else VBAT through Q (body diode + channel).</text>
<text x="223.52" y="63.754" size="1.27" layer="97" align="top-left">RT6160A: VSEL = GND gives 3.3 V; EN low disconnects and discharges 3V3.</text>
<text x="223.52" y="61.468" size="1.27" layer="97" align="top-left">I2C address 0x75 (optional; registers reset every time EN goes low).</text>
<text x="223.52" y="59.182" size="1.27" layer="97" align="top-left">D (RB168MM-40): low-leakage Schottky, keeps the battery from back-feeding VBUS.</text>
<wire x1="396.24" y1="0" x2="553.72" y2="0" width="0.1524" layer="97" style="shortdash"/>
<wire x1="426.72" y1="147.32" x2="396.24" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="396.24" y1="147.32" x2="396.24" y2="0" width="0.1524" layer="97" style="shortdash"/>
<text x="398.78" y="144.78" size="3.81" layer="97" align="top-left">Wake timer and 3V3 enable</text>
<text x="497.84" y="86.36" size="1.27" layer="97" align="top-left">DC_EN = TPL5111 DRVn OR USB present.</text>
<text x="497.84" y="84.074" size="1.27" layer="97" align="top-left">R(M_DRV) 22k = 1 min wake period</text>
<text x="497.84" y="81.788" size="1.27" layer="97" align="top-left">(43.2k: 5 min, 57.6k: 10 min, 124k: 1 h).</text>
<text x="497.84" y="79.502" size="1.27" layer="97" align="top-left">A rising edge on TPL_DONE ends a</text>
<text x="497.84" y="77.216" size="1.27" layer="97" align="top-left">wake cycle (Q10 / Q11 shift it to VBAT).</text>
<text x="497.84" y="74.93" size="1.27" layer="97" align="top-left">USB_EN = 0.68 x VBUS holds 3V3 on;</text>
<text x="497.84" y="72.644" size="1.27" layer="97" align="top-left">USB_DET_N is low while USB is present.</text>
<wire x1="553.72" y1="0" x2="650.24" y2="0" width="0.1524" layer="97" style="shortdash"/>
<wire x1="650.24" y1="0" x2="650.24" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="650.24" y1="147.32" x2="553.72" y2="147.32" width="0.1524" layer="97" style="shortdash"/>
<wire x1="553.72" y1="147.32" x2="553.72" y2="0" width="0.1524" layer="97" style="shortdash"/>
<text x="556.26" y="144.78" size="3.81" layer="97" align="top-left">Test pads</text>
<text x="558.8" y="30.48" size="1.778" layer="97" align="top-left">Solar E-Ink display v2</text>
<text x="558.8" y="28.194" size="1.778" layer="97" align="top-left">Schematic revision G</text>
<text x="558.8" y="25.908" size="1.778" layer="97" align="top-left">nRF54L15 / SPV1050 / RT6160A</text>
<text x="558.8" y="23.622" size="1.778" layer="97" align="top-left">TPL5111 / RV-3028-C7 / BME280</text>
<text x="558.8" y="21.336" size="1.778" layer="97" align="top-left">Sheet 1/1</text>
<frame x1="-10.16" y1="-10.16" x2="660.4" y2="441.96" columns="8" rows="5" layer="94"/>
</plain>
<instances>
<instance part="U1" gate="G$1" x="106.68" y="391.16" smashed="yes">
<attribute name="NAME" x="91.44" y="394.462" size="1.778" layer="95"/>
<attribute name="VALUE" x="91.44" y="304.038" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="C1" gate="G$1" x="30.48" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="28.702" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="32.258" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP1" gate="G$1" x="30.48" y="398.78" smashed="yes"/>
<instance part="C2" gate="G$1" x="40.64" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="38.862" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="42.418" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP2" gate="G$1" x="40.64" y="398.78" smashed="yes"/>
<instance part="C3" gate="G$1" x="50.8" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="49.022" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="52.578" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP3" gate="G$1" x="50.8" y="398.78" smashed="yes"/>
<instance part="C4" gate="G$1" x="60.96" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="59.182" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="62.738" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP4" gate="G$1" x="60.96" y="398.78" smashed="yes"/>
<instance part="C5" gate="G$1" x="71.12" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="69.342" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="72.898" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP5" gate="G$1" x="71.12" y="398.78" smashed="yes"/>
<instance part="SUP6" gate="G$1" x="20.32" y="414.02" smashed="yes">
<attribute name="VALUE" x="20.32" y="415.798" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="L1" gate="G$1" x="147.32" y="411.48" smashed="yes">
<attribute name="NAME" x="144.78" y="413.258" size="1.27" layer="95"/>
<attribute name="VALUE" x="144.78" y="409.702" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C6" gate="G$1" x="157.48" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="155.702" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="159.258" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP7" gate="G$1" x="157.48" y="398.78" smashed="yes"/>
<instance part="FB1" gate="G$1" x="177.8" y="411.48" smashed="yes">
<attribute name="NAME" x="175.26" y="413.258" size="1.27" layer="95"/>
<attribute name="VALUE" x="175.26" y="409.702" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C7" gate="G$1" x="187.96" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="186.182" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="189.738" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP8" gate="G$1" x="187.96" y="398.78" smashed="yes"/>
<instance part="C8" gate="G$1" x="198.12" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="196.342" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="199.898" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP9" gate="G$1" x="198.12" y="398.78" smashed="yes"/>
<instance part="C9" gate="G$1" x="208.28" y="406.4" smashed="yes" rot="R90">
<attribute name="NAME" x="206.502" y="403.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="210.058" y="403.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP10" gate="G$1" x="208.28" y="398.78" smashed="yes"/>
<instance part="Y1" gate="G$1" x="78.74" y="365.76" smashed="yes" rot="R270">
<attribute name="NAME" x="81.534" y="368.3" size="1.27" layer="95" rot="R270"/>
<attribute name="VALUE" x="75.946" y="364.998" size="1.27" layer="96" rot="R270" align="top-left"/>
</instance>
<instance part="SUP11" gate="G$1" x="71.12" y="365.76" smashed="yes" rot="R270"/>
<instance part="Y2" gate="G$1" x="78.74" y="347.98" smashed="yes" rot="R90">
<attribute name="NAME" x="76.962" y="345.44" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="80.518" y="345.44" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="C10" gate="G$1" x="78.74" y="322.58" smashed="yes" rot="R90">
<attribute name="NAME" x="76.962" y="320.04" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="80.518" y="320.04" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP12" gate="G$1" x="78.74" y="314.96" smashed="yes"/>
<instance part="R1" gate="G$1" x="68.58" y="327.66" smashed="yes">
<attribute name="NAME" x="66.04" y="329.438" size="1.27" layer="95"/>
<attribute name="VALUE" x="66.04" y="325.882" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP13" gate="G$1" x="83.82" y="304.8" smashed="yes"/>
<instance part="L2" gate="G$1" x="137.16" y="309.88" smashed="yes">
<attribute name="NAME" x="134.62" y="311.658" size="1.27" layer="95"/>
<attribute name="VALUE" x="134.62" y="308.102" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C11" gate="G$1" x="147.32" y="304.8" smashed="yes" rot="R90">
<attribute name="NAME" x="145.542" y="302.26" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="149.098" y="302.26" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP14" gate="G$1" x="147.32" y="297.18" smashed="yes"/>
<instance part="L3" gate="G$1" x="157.48" y="309.88" smashed="yes">
<attribute name="NAME" x="154.94" y="311.658" size="1.27" layer="95"/>
<attribute name="VALUE" x="154.94" y="308.102" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C12" gate="G$1" x="167.64" y="304.8" smashed="yes" rot="R90">
<attribute name="NAME" x="165.862" y="302.26" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="169.418" y="302.26" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP15" gate="G$1" x="167.64" y="297.18" smashed="yes"/>
<instance part="L4" gate="G$1" x="177.8" y="309.88" smashed="yes">
<attribute name="NAME" x="175.26" y="311.658" size="1.27" layer="95"/>
<attribute name="VALUE" x="175.26" y="308.102" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C13" gate="G$1" x="187.96" y="304.8" smashed="yes" rot="R90">
<attribute name="NAME" x="186.182" y="302.26" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="189.738" y="302.26" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP16" gate="G$1" x="187.96" y="297.18" smashed="yes"/>
<instance part="C14" gate="G$1" x="198.12" y="304.8" smashed="yes" rot="R90">
<attribute name="NAME" x="196.342" y="302.26" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="199.898" y="302.26" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP17" gate="G$1" x="198.12" y="297.18" smashed="yes"/>
<instance part="R2" gate="G$1" x="208.28" y="309.88" smashed="yes">
<attribute name="NAME" x="205.74" y="311.658" size="1.27" layer="95"/>
<attribute name="VALUE" x="205.74" y="308.102" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C15" gate="G$1" x="220.98" y="304.8" smashed="yes" rot="R90">
<attribute name="NAME" x="219.202" y="302.26" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="222.758" y="302.26" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP18" gate="G$1" x="220.98" y="297.18" smashed="yes"/>
<instance part="AE1" gate="G$1" x="231.14" y="314.96" smashed="yes">
<attribute name="NAME" x="238.76" y="316.484" size="1.27" layer="95"/>
<attribute name="VALUE" x="238.76" y="314.706" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP19" gate="G$1" x="236.22" y="307.34" smashed="yes"/>
<instance part="J2" gate="G$1" x="431.8" y="411.48" smashed="yes">
<attribute name="NAME" x="421.64" y="414.782" size="1.778" layer="95"/>
<attribute name="VALUE" x="421.64" y="344.678" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="SUP20" gate="G$1" x="416.56" y="393.7" smashed="yes" rot="R270"/>
<instance part="SUP21" gate="G$1" x="416.56" y="370.84" smashed="yes" rot="R270"/>
<instance part="SUP22" gate="G$1" x="416.56" y="347.98" smashed="yes" rot="R270"/>
<instance part="C16" gate="G$1" x="391.16" y="383.54" smashed="yes" rot="R90">
<attribute name="NAME" x="389.382" y="381" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="392.938" y="381" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP23" gate="G$1" x="391.16" y="375.92" smashed="yes"/>
<instance part="C17" gate="G$1" x="381" y="383.54" smashed="yes" rot="R90">
<attribute name="NAME" x="379.222" y="381" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="382.778" y="381" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP24" gate="G$1" x="381" y="375.92" smashed="yes"/>
<instance part="SUP25" gate="G$1" x="375.92" y="391.16" smashed="yes">
<attribute name="VALUE" x="375.92" y="392.938" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP26" gate="G$1" x="264.16" y="403.86" smashed="yes">
<attribute name="VALUE" x="264.16" y="405.638" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="C18" gate="G$1" x="264.16" y="396.24" smashed="yes" rot="R90">
<attribute name="NAME" x="262.382" y="393.7" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="265.938" y="393.7" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP27" gate="G$1" x="264.16" y="388.62" smashed="yes"/>
<instance part="L5" gate="G$1" x="281.94" y="401.32" smashed="yes">
<attribute name="NAME" x="279.4" y="403.098" size="1.27" layer="95"/>
<attribute name="VALUE" x="279.4" y="399.542" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="Q1" gate="G$1" x="304.8" y="391.16" smashed="yes">
<attribute name="NAME" x="306.324" y="391.922" size="1.27" layer="95"/>
<attribute name="VALUE" x="306.324" y="390.398" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R3" gate="G$1" x="292.1" y="386.08" smashed="yes" rot="R90">
<attribute name="NAME" x="290.322" y="383.54" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="293.878" y="383.54" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP28" gate="G$1" x="292.1" y="378.46" smashed="yes"/>
<instance part="R4" gate="G$1" x="304.8" y="373.38" smashed="yes" rot="R90">
<attribute name="NAME" x="303.022" y="370.84" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="306.578" y="370.84" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP29" gate="G$1" x="304.8" y="365.76" smashed="yes"/>
<instance part="D1" gate="G$1" x="335.28" y="401.32" smashed="yes">
<attribute name="NAME" x="332.74" y="403.352" size="1.27" layer="95"/>
<attribute name="VALUE" x="332.74" y="399.288" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C19" gate="G$1" x="363.22" y="396.24" smashed="yes" rot="R90">
<attribute name="NAME" x="361.442" y="393.7" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="364.998" y="393.7" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP30" gate="G$1" x="363.22" y="388.62" smashed="yes"/>
<instance part="C20" gate="G$1" x="322.58" y="396.24" smashed="yes" rot="R90">
<attribute name="NAME" x="320.802" y="393.7" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="324.358" y="393.7" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="D2" gate="G$1" x="322.58" y="375.92" smashed="yes" rot="R270">
<attribute name="NAME" x="324.612" y="378.46" size="1.27" layer="95" rot="R270"/>
<attribute name="VALUE" x="320.548" y="378.46" size="1.27" layer="96" rot="R270" align="top-left"/>
</instance>
<instance part="SUP31" gate="G$1" x="322.58" y="368.3" smashed="yes"/>
<instance part="D3" gate="G$1" x="335.28" y="386.08" smashed="yes" rot="R180">
<attribute name="NAME" x="337.82" y="384.048" size="1.27" layer="95" rot="R180"/>
<attribute name="VALUE" x="337.82" y="388.112" size="1.27" layer="96" rot="R180" align="top-left"/>
</instance>
<instance part="C21" gate="G$1" x="345.44" y="381" smashed="yes" rot="R90">
<attribute name="NAME" x="343.662" y="378.46" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="347.218" y="378.46" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP32" gate="G$1" x="345.44" y="373.38" smashed="yes"/>
<instance part="C22" gate="G$1" x="269.24" y="335.28" smashed="yes" rot="R90">
<attribute name="NAME" x="267.462" y="332.74" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="271.018" y="332.74" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP33" gate="G$1" x="269.24" y="327.66" smashed="yes"/>
<instance part="C23" gate="G$1" x="284.48" y="335.28" smashed="yes" rot="R90">
<attribute name="NAME" x="282.702" y="332.74" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="286.258" y="332.74" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP34" gate="G$1" x="284.48" y="327.66" smashed="yes"/>
<instance part="C24" gate="G$1" x="299.72" y="335.28" smashed="yes" rot="R90">
<attribute name="NAME" x="297.942" y="332.74" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="301.498" y="332.74" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP35" gate="G$1" x="299.72" y="327.66" smashed="yes"/>
<instance part="C25" gate="G$1" x="314.96" y="335.28" smashed="yes" rot="R90">
<attribute name="NAME" x="313.182" y="332.74" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="316.738" y="332.74" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP36" gate="G$1" x="314.96" y="327.66" smashed="yes"/>
<instance part="C26" gate="G$1" x="330.2" y="335.28" smashed="yes" rot="R90">
<attribute name="NAME" x="328.422" y="332.74" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="331.978" y="332.74" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP37" gate="G$1" x="330.2" y="327.66" smashed="yes"/>
<instance part="C27" gate="G$1" x="345.44" y="335.28" smashed="yes" rot="R90">
<attribute name="NAME" x="343.662" y="332.74" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="347.218" y="332.74" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP38" gate="G$1" x="345.44" y="327.66" smashed="yes"/>
<instance part="R47" gate="G$1" x="365.76" y="330.2" smashed="yes" rot="R90">
<attribute name="NAME" x="363.982" y="327.66" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="367.538" y="327.66" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP39" gate="G$1" x="365.76" y="337.82" smashed="yes">
<attribute name="VALUE" x="365.76" y="339.598" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R48" gate="G$1" x="378.46" y="330.2" smashed="yes" rot="R90">
<attribute name="NAME" x="376.682" y="327.66" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="380.238" y="327.66" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP40" gate="G$1" x="378.46" y="337.82" smashed="yes">
<attribute name="VALUE" x="378.46" y="339.598" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="U11" gate="G$1" x="436.88" y="325.12" smashed="yes">
<attribute name="NAME" x="429.26" y="328.422" size="1.778" layer="95"/>
<attribute name="VALUE" x="429.26" y="298.958" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="C53" gate="G$1" x="406.4" y="330.2" smashed="yes" rot="R90">
<attribute name="NAME" x="404.622" y="327.66" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="408.178" y="327.66" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP41" gate="G$1" x="406.4" y="322.58" smashed="yes"/>
<instance part="R55" gate="G$1" x="391.16" y="330.2" smashed="yes" rot="R90">
<attribute name="NAME" x="389.382" y="327.66" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="392.938" y="327.66" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP42" gate="G$1" x="391.16" y="337.82" smashed="yes">
<attribute name="VALUE" x="391.16" y="339.598" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP43" gate="G$1" x="424.18" y="302.26" smashed="yes" rot="R270"/>
<instance part="U2" gate="G$1" x="523.24" y="401.32" smashed="yes">
<attribute name="NAME" x="513.08" y="404.622" size="1.778" layer="95"/>
<attribute name="VALUE" x="513.08" y="382.778" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="C28" gate="G$1" x="487.68" y="396.24" smashed="yes" rot="R90">
<attribute name="NAME" x="485.902" y="393.7" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="489.458" y="393.7" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP44" gate="G$1" x="487.68" y="388.62" smashed="yes"/>
<instance part="R5" gate="G$1" x="502.92" y="396.24" smashed="yes">
<attribute name="NAME" x="500.38" y="398.018" size="1.27" layer="95"/>
<attribute name="VALUE" x="500.38" y="394.462" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP46" gate="G$1" x="495.3" y="396.24" smashed="yes" rot="R270"/>
<instance part="SUP47" gate="G$1" x="508" y="391.16" smashed="yes" rot="R270"/>
<instance part="R6" gate="G$1" x="594.36" y="416.56" smashed="yes">
<attribute name="NAME" x="591.82" y="418.338" size="1.27" layer="95"/>
<attribute name="VALUE" x="591.82" y="414.782" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP48" gate="G$1" x="604.52" y="419.1" smashed="yes">
<attribute name="VALUE" x="604.52" y="420.878" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R50" gate="G$1" x="553.72" y="388.62" smashed="yes" rot="R90">
<attribute name="NAME" x="551.942" y="386.08" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="555.498" y="386.08" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="Q18" gate="G$1" x="568.96" y="393.7" smashed="yes">
<attribute name="NAME" x="570.484" y="394.462" size="1.27" layer="95"/>
<attribute name="VALUE" x="570.484" y="392.938" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R51" gate="G$1" x="581.66" y="393.7" smashed="yes" rot="R90">
<attribute name="NAME" x="579.882" y="391.16" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="583.438" y="391.16" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP51" gate="G$1" x="581.66" y="386.08" smashed="yes"/>
<instance part="Q21" gate="G$1" x="584.2" y="411.48" smashed="yes">
<attribute name="NAME" x="585.724" y="412.242" size="1.27" layer="95"/>
<attribute name="VALUE" x="585.724" y="410.718" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP52" gate="G$1" x="584.2" y="403.86" smashed="yes"/>
<instance part="C52" gate="G$1" x="594.36" y="398.78" smashed="yes">
<attribute name="NAME" x="591.82" y="400.558" size="1.27" layer="95"/>
<attribute name="VALUE" x="591.82" y="397.002" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R52" gate="G$1" x="607.06" y="393.7" smashed="yes" rot="R90">
<attribute name="NAME" x="605.282" y="391.16" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="608.838" y="391.16" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP53" gate="G$1" x="607.06" y="386.08" smashed="yes"/>
<instance part="Q19" gate="G$1" x="619.76" y="398.78" smashed="yes">
<attribute name="NAME" x="621.284" y="399.542" size="1.27" layer="95"/>
<attribute name="VALUE" x="621.284" y="398.018" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP54" gate="G$1" x="619.76" y="391.16" smashed="yes"/>
<instance part="R53" gate="G$1" x="624.84" y="414.02" smashed="yes" rot="R90">
<attribute name="NAME" x="623.062" y="411.48" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="626.618" y="411.48" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="Q20" gate="G$1" x="635" y="408.94" smashed="yes">
<attribute name="NAME" x="636.524" y="409.702" size="1.27" layer="95"/>
<attribute name="VALUE" x="636.524" y="408.178" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP55" gate="G$1" x="629.92" y="421.64" smashed="yes">
<attribute name="VALUE" x="629.92" y="423.418" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="D14" gate="G$1" x="635" y="396.24" smashed="yes" rot="R270">
<attribute name="NAME" x="637.032" y="398.78" size="1.27" layer="95" rot="R270"/>
<attribute name="VALUE" x="632.968" y="398.78" size="1.27" layer="96" rot="R270" align="top-left"/>
</instance>
<instance part="C31" gate="G$1" x="502.92" y="320.04" smashed="yes" rot="R90">
<attribute name="NAME" x="501.142" y="317.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="504.698" y="317.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP56" gate="G$1" x="502.92" y="312.42" smashed="yes"/>
<instance part="C32" gate="G$1" x="490.22" y="320.04" smashed="yes" rot="R90">
<attribute name="NAME" x="488.442" y="317.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="491.998" y="317.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP57" gate="G$1" x="490.22" y="312.42" smashed="yes"/>
<instance part="SUP58" gate="G$1" x="477.52" y="327.66" smashed="yes">
<attribute name="VALUE" x="477.52" y="329.438" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP59" gate="G$1" x="513.08" y="309.88" smashed="yes"/>
<instance part="R7" gate="G$1" x="589.28" y="330.2" smashed="yes" rot="R90">
<attribute name="NAME" x="587.502" y="327.66" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="591.058" y="327.66" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP60" gate="G$1" x="589.28" y="337.82" smashed="yes">
<attribute name="VALUE" x="589.28" y="339.598" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R8" gate="G$1" x="604.52" y="330.2" smashed="yes" rot="R90">
<attribute name="NAME" x="602.742" y="327.66" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="606.298" y="327.66" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP61" gate="G$1" x="604.52" y="337.82" smashed="yes">
<attribute name="VALUE" x="604.52" y="339.598" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="J1" gate="G$1" x="25.4" y="259.08" smashed="yes">
<attribute name="NAME" x="15.24" y="262.382" size="1.778" layer="95"/>
<attribute name="VALUE" x="15.24" y="225.298" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="F1" gate="G$1" x="55.88" y="259.08" smashed="yes">
<attribute name="NAME" x="53.34" y="260.858" size="1.27" layer="95"/>
<attribute name="VALUE" x="53.34" y="257.302" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP62" gate="G$1" x="76.2" y="261.62" smashed="yes">
<attribute name="VALUE" x="76.2" y="263.398" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP63" gate="G$1" x="43.18" y="226.06" smashed="yes"/>
<instance part="R9" gate="G$1" x="71.12" y="218.44" smashed="yes" rot="R90">
<attribute name="NAME" x="69.342" y="215.9" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="72.898" y="215.9" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP64" gate="G$1" x="71.12" y="210.82" smashed="yes"/>
<instance part="R10" gate="G$1" x="86.36" y="218.44" smashed="yes" rot="R90">
<attribute name="NAME" x="84.582" y="215.9" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="88.138" y="215.9" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP65" gate="G$1" x="86.36" y="210.82" smashed="yes"/>
<instance part="U4" gate="G$1" x="86.36" y="187.96" smashed="yes">
<attribute name="NAME" x="78.74" y="191.262" size="1.778" layer="95"/>
<attribute name="VALUE" x="78.74" y="182.118" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="SUP66" gate="G$1" x="101.6" y="190.5" smashed="yes">
<attribute name="VALUE" x="101.6" y="192.278" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP67" gate="G$1" x="101.6" y="182.88" smashed="yes"/>
<instance part="U5" gate="G$1" x="203.2" y="259.08" smashed="yes">
<attribute name="NAME" x="193.04" y="262.382" size="1.778" layer="95"/>
<attribute name="VALUE" x="193.04" y="210.058" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="SUP68" gate="G$1" x="182.88" y="261.62" smashed="yes">
<attribute name="VALUE" x="182.88" y="263.398" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R11" gate="G$1" x="177.8" y="243.84" smashed="yes">
<attribute name="NAME" x="175.26" y="245.618" size="1.27" layer="95"/>
<attribute name="VALUE" x="175.26" y="242.062" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP69" gate="G$1" x="185.42" y="228.6" smashed="yes"/>
<instance part="U9" gate="G$1" x="259.08" y="274.32" smashed="yes">
<attribute name="NAME" x="248.92" y="277.622" size="1.778" layer="95"/>
<attribute name="VALUE" x="248.92" y="255.778" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="SUP70" gate="G$1" x="243.84" y="259.08" smashed="yes" rot="R270"/>
<instance part="SUP71" gate="G$1" x="279.4" y="276.86" smashed="yes">
<attribute name="VALUE" x="279.4" y="278.638" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R13" gate="G$1" x="279.4" y="269.24" smashed="yes" rot="R90">
<attribute name="NAME" x="277.622" y="266.7" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="281.178" y="266.7" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R54" gate="G$1" x="289.56" y="264.16" smashed="yes">
<attribute name="NAME" x="287.02" y="265.938" size="1.27" layer="95"/>
<attribute name="VALUE" x="287.02" y="262.382" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="U10" gate="G$1" x="259.08" y="248.92" smashed="yes">
<attribute name="NAME" x="248.92" y="252.222" size="1.778" layer="95"/>
<attribute name="VALUE" x="248.92" y="230.378" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="R14" gate="G$1" x="233.68" y="233.68" smashed="yes" rot="R90">
<attribute name="NAME" x="231.902" y="231.14" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="235.458" y="231.14" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP72" gate="G$1" x="243.84" y="243.84" smashed="yes" rot="R270"/>
<instance part="SUP73" gate="G$1" x="243.84" y="233.68" smashed="yes" rot="R270"/>
<instance part="SUP74" gate="G$1" x="276.86" y="251.46" smashed="yes">
<attribute name="VALUE" x="276.86" y="253.238" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R49" gate="G$1" x="287.02" y="243.84" smashed="yes" rot="R90">
<attribute name="NAME" x="285.242" y="241.3" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="288.798" y="241.3" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP75" gate="G$1" x="287.02" y="251.46" smashed="yes">
<attribute name="VALUE" x="287.02" y="253.238" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="C33" gate="G$1" x="142.24" y="193.04" smashed="yes" rot="R90">
<attribute name="NAME" x="140.462" y="190.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="144.018" y="190.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP76" gate="G$1" x="142.24" y="185.42" smashed="yes"/>
<instance part="C34" gate="G$1" x="152.4" y="193.04" smashed="yes" rot="R90">
<attribute name="NAME" x="150.622" y="190.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="154.178" y="190.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP77" gate="G$1" x="152.4" y="185.42" smashed="yes"/>
<instance part="SUP78" gate="G$1" x="142.24" y="200.66" smashed="yes">
<attribute name="VALUE" x="142.24" y="202.438" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="C35" gate="G$1" x="167.64" y="193.04" smashed="yes" rot="R90">
<attribute name="NAME" x="165.862" y="190.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="169.418" y="190.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP79" gate="G$1" x="167.64" y="185.42" smashed="yes"/>
<instance part="C36" gate="G$1" x="177.8" y="193.04" smashed="yes" rot="R90">
<attribute name="NAME" x="176.022" y="190.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="179.578" y="190.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP80" gate="G$1" x="177.8" y="185.42" smashed="yes"/>
<instance part="C48" gate="G$1" x="187.96" y="193.04" smashed="yes" rot="R90">
<attribute name="NAME" x="186.182" y="190.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="189.738" y="190.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP81" gate="G$1" x="187.96" y="185.42" smashed="yes"/>
<instance part="C49" gate="G$1" x="198.12" y="193.04" smashed="yes" rot="R90">
<attribute name="NAME" x="196.342" y="190.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="199.898" y="190.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP82" gate="G$1" x="198.12" y="185.42" smashed="yes"/>
<instance part="R15" gate="G$1" x="223.52" y="193.04" smashed="yes" rot="R90">
<attribute name="NAME" x="221.742" y="190.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="225.298" y="190.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP83" gate="G$1" x="223.52" y="200.66" smashed="yes">
<attribute name="VALUE" x="223.52" y="202.438" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R16" gate="G$1" x="223.52" y="177.8" smashed="yes" rot="R90">
<attribute name="NAME" x="221.742" y="175.26" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="225.298" y="175.26" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP84" gate="G$1" x="223.52" y="170.18" smashed="yes"/>
<instance part="C50" gate="G$1" x="254" y="165.1" smashed="yes" rot="R90">
<attribute name="NAME" x="252.222" y="162.56" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="255.778" y="162.56" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP85" gate="G$1" x="254" y="157.48" smashed="yes"/>
<instance part="C51" gate="G$1" x="264.16" y="165.1" smashed="yes" rot="R90">
<attribute name="NAME" x="262.382" y="162.56" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="265.938" y="162.56" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP86" gate="G$1" x="264.16" y="157.48" smashed="yes"/>
<instance part="SUP87" gate="G$1" x="254" y="172.72" smashed="yes">
<attribute name="VALUE" x="254" y="174.498" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="Q4" gate="G$1" x="274.32" y="223.52" smashed="yes">
<attribute name="NAME" x="275.844" y="224.282" size="1.27" layer="95"/>
<attribute name="VALUE" x="275.844" y="222.758" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R17" gate="G$1" x="259.08" y="223.52" smashed="yes">
<attribute name="NAME" x="256.54" y="225.298" size="1.27" layer="95"/>
<attribute name="VALUE" x="256.54" y="221.742" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="D11" gate="G$1" x="284.48" y="231.14" smashed="yes" rot="R180">
<attribute name="NAME" x="287.02" y="229.108" size="1.27" layer="95" rot="R180"/>
<attribute name="VALUE" x="287.02" y="233.172" size="1.27" layer="96" rot="R180" align="top-left"/>
</instance>
<instance part="Q5" gate="G$1" x="274.32" y="187.96" smashed="yes">
<attribute name="NAME" x="275.844" y="188.722" size="1.27" layer="95"/>
<attribute name="VALUE" x="275.844" y="187.198" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R18" gate="G$1" x="259.08" y="187.96" smashed="yes">
<attribute name="NAME" x="256.54" y="189.738" size="1.27" layer="95"/>
<attribute name="VALUE" x="256.54" y="186.182" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="D12" gate="G$1" x="284.48" y="195.58" smashed="yes" rot="R180">
<attribute name="NAME" x="287.02" y="193.548" size="1.27" layer="95" rot="R180"/>
<attribute name="VALUE" x="287.02" y="197.612" size="1.27" layer="96" rot="R180" align="top-left"/>
</instance>
<instance part="J3" gate="G$1" x="365.76" y="259.08" smashed="yes">
<attribute name="NAME" x="355.6" y="262.382" size="1.778" layer="95"/>
<attribute name="VALUE" x="355.6" y="250.698" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="SUP88" gate="G$1" x="345.44" y="261.62" smashed="yes">
<attribute name="VALUE" x="345.44" y="263.398" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP89" gate="G$1" x="383.54" y="251.46" smashed="yes"/>
<instance part="SW_RST" gate="G$1" x="330.2" y="218.44" smashed="yes" rot="R90">
<attribute name="NAME" x="328.422" y="215.9" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="331.978" y="215.9" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP90" gate="G$1" x="330.2" y="210.82" smashed="yes"/>
<instance part="C37" gate="G$1" x="345.44" y="228.6" smashed="yes" rot="R90">
<attribute name="NAME" x="343.662" y="226.06" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="347.218" y="226.06" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP91" gate="G$1" x="345.44" y="236.22" smashed="yes">
<attribute name="VALUE" x="345.44" y="237.998" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="D13" gate="G$1" x="340.36" y="215.9" smashed="yes" rot="R90">
<attribute name="NAME" x="338.328" y="213.36" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="342.392" y="213.36" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP92" gate="G$1" x="340.36" y="208.28" smashed="yes"/>
<instance part="SW_BOOT" gate="G$1" x="381" y="218.44" smashed="yes" rot="R90">
<attribute name="NAME" x="379.222" y="215.9" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="382.778" y="215.9" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP93" gate="G$1" x="381" y="210.82" smashed="yes"/>
<instance part="R19" gate="G$1" x="396.24" y="228.6" smashed="yes" rot="R90">
<attribute name="NAME" x="394.462" y="226.06" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="398.018" y="226.06" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP94" gate="G$1" x="396.24" y="236.22" smashed="yes">
<attribute name="VALUE" x="396.24" y="237.998" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP95" gate="G$1" x="441.96" y="261.62" smashed="yes">
<attribute name="VALUE" x="441.96" y="263.398" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SUP96" gate="G$1" x="523.24" y="271.78" smashed="yes">
<attribute name="VALUE" x="523.24" y="273.558" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="SW_BTN0" gate="G$1" x="454.66" y="259.08" smashed="yes">
<attribute name="NAME" x="452.12" y="260.858" size="1.27" layer="95"/>
<attribute name="VALUE" x="452.12" y="257.302" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R20" gate="G$1" x="510.54" y="269.24" smashed="yes">
<attribute name="NAME" x="508" y="271.018" size="1.27" layer="95"/>
<attribute name="VALUE" x="508" y="267.462" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R21" gate="G$1" x="480.06" y="254" smashed="yes" rot="R90">
<attribute name="NAME" x="478.282" y="251.46" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="481.838" y="251.46" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP97" gate="G$1" x="480.06" y="246.38" smashed="yes"/>
<instance part="D4" gate="G$1" x="467.36" y="254" smashed="yes" rot="R270">
<attribute name="NAME" x="469.392" y="256.54" size="1.27" layer="95" rot="R270"/>
<attribute name="VALUE" x="465.328" y="256.54" size="1.27" layer="96" rot="R270" align="top-left"/>
</instance>
<instance part="Q12" gate="G$1" x="497.84" y="259.08" smashed="yes">
<attribute name="NAME" x="499.364" y="259.842" size="1.27" layer="95"/>
<attribute name="VALUE" x="499.364" y="258.318" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP98" gate="G$1" x="497.84" y="251.46" smashed="yes"/>
<instance part="SW_BTN1" gate="G$1" x="454.66" y="226.06" smashed="yes">
<attribute name="NAME" x="452.12" y="227.838" size="1.27" layer="95"/>
<attribute name="VALUE" x="452.12" y="224.282" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R22" gate="G$1" x="510.54" y="236.22" smashed="yes">
<attribute name="NAME" x="508" y="237.998" size="1.27" layer="95"/>
<attribute name="VALUE" x="508" y="234.442" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R23" gate="G$1" x="480.06" y="220.98" smashed="yes" rot="R90">
<attribute name="NAME" x="478.282" y="218.44" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="481.838" y="218.44" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP99" gate="G$1" x="480.06" y="213.36" smashed="yes"/>
<instance part="D5" gate="G$1" x="467.36" y="220.98" smashed="yes" rot="R270">
<attribute name="NAME" x="469.392" y="223.52" size="1.27" layer="95" rot="R270"/>
<attribute name="VALUE" x="465.328" y="223.52" size="1.27" layer="96" rot="R270" align="top-left"/>
</instance>
<instance part="Q13" gate="G$1" x="497.84" y="226.06" smashed="yes">
<attribute name="NAME" x="499.364" y="226.822" size="1.27" layer="95"/>
<attribute name="VALUE" x="499.364" y="225.298" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP100" gate="G$1" x="497.84" y="218.44" smashed="yes"/>
<instance part="SW_BTN2" gate="G$1" x="454.66" y="193.04" smashed="yes">
<attribute name="NAME" x="452.12" y="194.818" size="1.27" layer="95"/>
<attribute name="VALUE" x="452.12" y="191.262" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R24" gate="G$1" x="510.54" y="203.2" smashed="yes">
<attribute name="NAME" x="508" y="204.978" size="1.27" layer="95"/>
<attribute name="VALUE" x="508" y="201.422" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R25" gate="G$1" x="480.06" y="187.96" smashed="yes" rot="R90">
<attribute name="NAME" x="478.282" y="185.42" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="481.838" y="185.42" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP101" gate="G$1" x="480.06" y="180.34" smashed="yes"/>
<instance part="D6" gate="G$1" x="467.36" y="187.96" smashed="yes" rot="R270">
<attribute name="NAME" x="469.392" y="190.5" size="1.27" layer="95" rot="R270"/>
<attribute name="VALUE" x="465.328" y="190.5" size="1.27" layer="96" rot="R270" align="top-left"/>
</instance>
<instance part="Q14" gate="G$1" x="497.84" y="193.04" smashed="yes">
<attribute name="NAME" x="499.364" y="193.802" size="1.27" layer="95"/>
<attribute name="VALUE" x="499.364" y="192.278" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP102" gate="G$1" x="497.84" y="185.42" smashed="yes"/>
<instance part="Q6" gate="G$1" x="589.28" y="243.84" smashed="yes">
<attribute name="NAME" x="590.804" y="244.602" size="1.27" layer="95"/>
<attribute name="VALUE" x="590.804" y="243.078" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP103" gate="G$1" x="581.66" y="256.54" smashed="yes">
<attribute name="VALUE" x="581.66" y="258.318" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R26" gate="G$1" x="574.04" y="248.92" smashed="yes" rot="R90">
<attribute name="NAME" x="572.262" y="246.38" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="575.818" y="246.38" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="Q7" gate="G$1" x="574.04" y="228.6" smashed="yes">
<attribute name="NAME" x="575.564" y="229.362" size="1.27" layer="95"/>
<attribute name="VALUE" x="575.564" y="227.838" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP104" gate="G$1" x="574.04" y="220.98" smashed="yes"/>
<instance part="R27" gate="G$1" x="558.8" y="223.52" smashed="yes" rot="R90">
<attribute name="NAME" x="557.022" y="220.98" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="560.578" y="220.98" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP105" gate="G$1" x="558.8" y="215.9" smashed="yes"/>
<instance part="R28" gate="G$1" x="589.28" y="231.14" smashed="yes" rot="R90">
<attribute name="NAME" x="587.502" y="228.6" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="591.058" y="228.6" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="C38" gate="G$1" x="599.44" y="218.44" smashed="yes" rot="R90">
<attribute name="NAME" x="597.662" y="215.9" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="601.218" y="215.9" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP106" gate="G$1" x="599.44" y="210.82" smashed="yes"/>
<instance part="R29" gate="G$1" x="589.28" y="215.9" smashed="yes" rot="R90">
<attribute name="NAME" x="587.502" y="213.36" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="591.058" y="213.36" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP107" gate="G$1" x="589.28" y="208.28" smashed="yes"/>
<instance part="U6" gate="G$1" x="111.76" y="116.84" smashed="yes">
<attribute name="NAME" x="99.06" y="120.142" size="1.778" layer="95"/>
<attribute name="VALUE" x="99.06" y="72.898" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="D7" gate="G$1" x="35.56" y="116.84" smashed="yes">
<attribute name="NAME" x="33.02" y="118.872" size="1.27" layer="95"/>
<attribute name="VALUE" x="33.02" y="114.808" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP108" gate="G$1" x="25.4" y="119.38" smashed="yes">
<attribute name="VALUE" x="25.4" y="121.158" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="D8" gate="G$1" x="35.56" y="132.08" smashed="yes">
<attribute name="NAME" x="33.02" y="134.112" size="1.27" layer="95"/>
<attribute name="VALUE" x="33.02" y="130.048" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C39" gate="G$1" x="76.2" y="111.76" smashed="yes" rot="R90">
<attribute name="NAME" x="74.422" y="109.22" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="77.978" y="109.22" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP109" gate="G$1" x="76.2" y="104.14" smashed="yes"/>
<instance part="L6" gate="G$1" x="88.9" y="106.68" smashed="yes" rot="R90">
<attribute name="NAME" x="87.122" y="104.14" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="90.678" y="104.14" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R30" gate="G$1" x="60.96" y="111.76" smashed="yes" rot="R90">
<attribute name="NAME" x="59.182" y="109.22" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="62.738" y="109.22" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R31" gate="G$1" x="60.96" y="88.9" smashed="yes" rot="R90">
<attribute name="NAME" x="59.182" y="86.36" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="62.738" y="86.36" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R32" gate="G$1" x="60.96" y="73.66" smashed="yes" rot="R90">
<attribute name="NAME" x="59.182" y="71.12" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="62.738" y="71.12" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP110" gate="G$1" x="60.96" y="66.04" smashed="yes"/>
<instance part="C40" gate="G$1" x="78.74" y="86.36" smashed="yes" rot="R90">
<attribute name="NAME" x="76.962" y="83.82" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="80.518" y="83.82" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP111" gate="G$1" x="78.74" y="78.74" smashed="yes"/>
<instance part="SUP112" gate="G$1" x="91.44" y="73.66" smashed="yes"/>
<instance part="R33" gate="G$1" x="167.64" y="111.76" smashed="yes" rot="R90">
<attribute name="NAME" x="165.862" y="109.22" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="169.418" y="109.22" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R34" gate="G$1" x="167.64" y="99.06" smashed="yes" rot="R90">
<attribute name="NAME" x="165.862" y="96.52" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="169.418" y="96.52" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R35" gate="G$1" x="167.64" y="86.36" smashed="yes" rot="R90">
<attribute name="NAME" x="165.862" y="83.82" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="169.418" y="83.82" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP113" gate="G$1" x="167.64" y="78.74" smashed="yes"/>
<instance part="C41" gate="G$1" x="182.88" y="111.76" smashed="yes" rot="R90">
<attribute name="NAME" x="181.102" y="109.22" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="184.658" y="109.22" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP114" gate="G$1" x="182.88" y="104.14" smashed="yes"/>
<instance part="BATT+" gate="G$1" x="20.32" y="40.64" smashed="yes">
<attribute name="NAME" x="14.478" y="40.64" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="C42" gate="G$1" x="33.02" y="35.56" smashed="yes" rot="R90">
<attribute name="NAME" x="31.242" y="33.02" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="34.798" y="33.02" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP115" gate="G$1" x="33.02" y="27.94" smashed="yes"/>
<instance part="BATT-" gate="G$1" x="20.32" y="20.32" smashed="yes">
<attribute name="NAME" x="14.478" y="20.32" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="SUP116" gate="G$1" x="25.4" y="20.32" smashed="yes" rot="R90"/>
<instance part="SOLAR+" gate="G$1" x="76.2" y="40.64" smashed="yes">
<attribute name="NAME" x="70.358" y="40.64" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="SOLAR-" gate="G$1" x="76.2" y="20.32" smashed="yes">
<attribute name="NAME" x="70.358" y="20.32" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="SUP117" gate="G$1" x="81.28" y="20.32" smashed="yes" rot="R90"/>
<instance part="R45" gate="G$1" x="116.84" y="30.48" smashed="yes" rot="R90">
<attribute name="NAME" x="115.062" y="27.94" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="118.618" y="27.94" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R46" gate="G$1" x="127" y="30.48" smashed="yes" rot="R90">
<attribute name="NAME" x="125.222" y="27.94" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="128.778" y="27.94" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="Q15" gate="G$1" x="147.32" y="35.56" smashed="yes">
<attribute name="NAME" x="150.368" y="33.274" size="1.27" layer="95"/>
<attribute name="VALUE" x="150.368" y="32.766" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="Q16" gate="G$1" x="147.32" y="15.24" smashed="yes">
<attribute name="NAME" x="148.844" y="16.002" size="1.27" layer="95"/>
<attribute name="VALUE" x="148.844" y="14.478" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP118" gate="G$1" x="147.32" y="7.62" smashed="yes"/>
<instance part="Q17" gate="G$1" x="106.68" y="15.24" smashed="yes">
<attribute name="NAME" x="108.204" y="16.002" size="1.27" layer="95"/>
<attribute name="VALUE" x="108.204" y="14.478" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP119" gate="G$1" x="106.68" y="7.62" smashed="yes"/>
<instance part="D9" gate="G$1" x="243.84" y="121.92" smashed="yes">
<attribute name="NAME" x="241.3" y="123.952" size="1.27" layer="95"/>
<attribute name="VALUE" x="241.3" y="119.888" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP120" gate="G$1" x="233.68" y="124.46" smashed="yes">
<attribute name="VALUE" x="233.68" y="126.238" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="Q8" gate="G$1" x="254" y="106.68" smashed="yes">
<attribute name="NAME" x="257.048" y="110.744" size="1.27" layer="95"/>
<attribute name="VALUE" x="257.048" y="110.236" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP121" gate="G$1" x="238.76" y="109.22" smashed="yes">
<attribute name="VALUE" x="238.76" y="110.998" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="C43" gate="G$1" x="284.48" y="101.6" smashed="yes" rot="R90">
<attribute name="NAME" x="282.702" y="99.06" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="286.258" y="99.06" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP122" gate="G$1" x="284.48" y="93.98" smashed="yes"/>
<instance part="C44" gate="G$1" x="294.64" y="101.6" smashed="yes" rot="R90">
<attribute name="NAME" x="292.862" y="99.06" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="296.418" y="99.06" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP123" gate="G$1" x="294.64" y="93.98" smashed="yes"/>
<instance part="U7" gate="G$1" x="330.2" y="106.68" smashed="yes">
<attribute name="NAME" x="322.58" y="109.982" size="1.778" layer="95"/>
<attribute name="VALUE" x="322.58" y="83.058" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="SUP124" gate="G$1" x="317.5" y="101.6" smashed="yes" rot="R270"/>
<instance part="SUP125" gate="G$1" x="314.96" y="83.82" smashed="yes"/>
<instance part="L7" gate="G$1" x="350.52" y="101.6" smashed="yes" rot="R90">
<attribute name="NAME" x="348.742" y="99.06" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="352.298" y="99.06" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="C45" gate="G$1" x="360.68" y="86.36" smashed="yes" rot="R90">
<attribute name="NAME" x="358.902" y="83.82" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="362.458" y="83.82" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP126" gate="G$1" x="360.68" y="78.74" smashed="yes"/>
<instance part="C46" gate="G$1" x="370.84" y="86.36" smashed="yes" rot="R90">
<attribute name="NAME" x="369.062" y="83.82" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="372.618" y="83.82" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP127" gate="G$1" x="370.84" y="78.74" smashed="yes"/>
<instance part="SUP128" gate="G$1" x="381" y="93.98" smashed="yes">
<attribute name="VALUE" x="381" y="95.758" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="U8" gate="G$1" x="462.28" y="111.76" smashed="yes">
<attribute name="NAME" x="449.58" y="115.062" size="1.778" layer="95"/>
<attribute name="VALUE" x="449.58" y="95.758" size="1.778" layer="96" align="top-left"/>
</instance>
<instance part="C47" gate="G$1" x="416.56" y="106.68" smashed="yes" rot="R90">
<attribute name="NAME" x="414.782" y="104.14" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="418.338" y="104.14" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP129" gate="G$1" x="416.56" y="99.06" smashed="yes"/>
<instance part="SUP130" gate="G$1" x="406.4" y="114.3" smashed="yes">
<attribute name="VALUE" x="406.4" y="116.078" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R36" gate="G$1" x="436.88" y="99.06" smashed="yes" rot="R90">
<attribute name="NAME" x="435.102" y="96.52" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="438.658" y="96.52" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP131" gate="G$1" x="436.88" y="91.44" smashed="yes"/>
<instance part="SUP132" gate="G$1" x="444.5" y="99.06" smashed="yes" rot="R270"/>
<instance part="D10" gate="G$1" x="515.62" y="109.22" smashed="yes">
<attribute name="NAME" x="510.54" y="113.792" size="1.27" layer="95"/>
<attribute name="VALUE" x="510.54" y="104.648" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R37" gate="G$1" x="530.86" y="104.14" smashed="yes" rot="R90">
<attribute name="NAME" x="529.082" y="101.6" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="532.638" y="101.6" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP133" gate="G$1" x="530.86" y="96.52" smashed="yes"/>
<instance part="R38" gate="G$1" x="487.68" y="86.36" smashed="yes" rot="R90">
<attribute name="NAME" x="485.902" y="83.82" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="489.458" y="83.82" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP134" gate="G$1" x="487.68" y="78.74" smashed="yes"/>
<instance part="R43" gate="G$1" x="472.44" y="25.4" smashed="yes" rot="R90">
<attribute name="NAME" x="470.662" y="22.86" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="474.218" y="22.86" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP135" gate="G$1" x="472.44" y="17.78" smashed="yes"/>
<instance part="Q10" gate="G$1" x="487.68" y="30.48" smashed="yes">
<attribute name="NAME" x="489.204" y="31.242" size="1.27" layer="95"/>
<attribute name="VALUE" x="489.204" y="29.718" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP136" gate="G$1" x="487.68" y="22.86" smashed="yes"/>
<instance part="R44" gate="G$1" x="497.84" y="45.72" smashed="yes" rot="R90">
<attribute name="NAME" x="496.062" y="43.18" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="499.618" y="43.18" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="Q11" gate="G$1" x="513.08" y="40.64" smashed="yes">
<attribute name="NAME" x="514.604" y="41.402" size="1.27" layer="95"/>
<attribute name="VALUE" x="514.604" y="39.878" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP137" gate="G$1" x="505.46" y="53.34" smashed="yes">
<attribute name="VALUE" x="505.46" y="55.118" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R40" gate="G$1" x="421.64" y="66.04" smashed="yes" rot="R90">
<attribute name="NAME" x="419.862" y="63.5" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="423.418" y="63.5" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP138" gate="G$1" x="421.64" y="73.66" smashed="yes">
<attribute name="VALUE" x="421.64" y="75.438" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="R41" gate="G$1" x="421.64" y="50.8" smashed="yes" rot="R90">
<attribute name="NAME" x="419.862" y="48.26" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="423.418" y="48.26" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP139" gate="G$1" x="421.64" y="43.18" smashed="yes"/>
<instance part="Q9" gate="G$1" x="452.12" y="58.42" smashed="yes">
<attribute name="NAME" x="453.644" y="59.182" size="1.27" layer="95"/>
<attribute name="VALUE" x="453.644" y="57.658" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="SUP140" gate="G$1" x="452.12" y="50.8" smashed="yes"/>
<instance part="R42" gate="G$1" x="452.12" y="71.12" smashed="yes" rot="R90">
<attribute name="NAME" x="450.342" y="68.58" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="453.898" y="68.58" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="SUP141" gate="G$1" x="452.12" y="78.74" smashed="yes">
<attribute name="VALUE" x="452.12" y="80.518" size="1.27" layer="96" align="bottom-center"/>
</instance>
<instance part="TP1" gate="G$1" x="574.04" y="124.46" smashed="yes">
<attribute name="NAME" x="568.198" y="124.46" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP2" gate="G$1" x="574.04" y="116.84" smashed="yes">
<attribute name="NAME" x="568.198" y="116.84" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP3" gate="G$1" x="574.04" y="109.22" smashed="yes">
<attribute name="NAME" x="568.198" y="109.22" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP4" gate="G$1" x="574.04" y="101.6" smashed="yes">
<attribute name="NAME" x="568.198" y="101.6" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP5" gate="G$1" x="574.04" y="93.98" smashed="yes">
<attribute name="NAME" x="568.198" y="93.98" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP6" gate="G$1" x="574.04" y="86.36" smashed="yes">
<attribute name="NAME" x="568.198" y="86.36" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP7" gate="G$1" x="574.04" y="78.74" smashed="yes">
<attribute name="NAME" x="568.198" y="78.74" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP8" gate="G$1" x="574.04" y="71.12" smashed="yes">
<attribute name="NAME" x="568.198" y="71.12" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP9" gate="G$1" x="574.04" y="63.5" smashed="yes">
<attribute name="NAME" x="568.198" y="63.5" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP10" gate="G$1" x="574.04" y="55.88" smashed="yes">
<attribute name="NAME" x="568.198" y="55.88" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="TP11" gate="G$1" x="574.04" y="48.26" smashed="yes">
<attribute name="NAME" x="568.198" y="48.26" size="1.27" layer="95" align="center-right"/>
</instance>
<instance part="SUP142" gate="G$1" x="579.12" y="48.26" smashed="yes" rot="R90"/>
<instance part="R56" gate="G$1" x="467.36" y="401.32" smashed="yes">
<attribute name="NAME" x="464.82" y="403.098" size="1.27" layer="95"/>
<attribute name="VALUE" x="464.82" y="399.542" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="C54" gate="G$1" x="477.52" y="396.24" smashed="yes" rot="R90">
<attribute name="NAME" x="475.742" y="393.7" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="479.298" y="393.7" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="Q22" gate="G$1" x="563.88" y="299.72" smashed="yes">
<attribute name="NAME" x="565.404" y="300.482" size="1.27" layer="95"/>
<attribute name="VALUE" x="565.404" y="298.958" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="Q23" gate="G$1" x="609.6" y="299.72" smashed="yes">
<attribute name="NAME" x="611.124" y="300.482" size="1.27" layer="95"/>
<attribute name="VALUE" x="611.124" y="298.958" size="1.27" layer="96" align="top-left"/>
</instance>
<instance part="R58" gate="G$1" x="574.04" y="314.96" smashed="yes" rot="R90">
<attribute name="NAME" x="572.262" y="312.42" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="575.818" y="312.42" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R59" gate="G$1" x="619.76" y="314.96" smashed="yes" rot="R90">
<attribute name="NAME" x="617.982" y="312.42" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="621.538" y="312.42" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="R57" gate="G$1" x="535.94" y="378.46" smashed="yes" rot="R90">
<attribute name="NAME" x="534.162" y="375.92" size="1.27" layer="95" rot="R90"/>
<attribute name="VALUE" x="537.718" y="375.92" size="1.27" layer="96" rot="R90" align="top-left"/>
</instance>
<instance part="U3" gate="G$1" x="535.94" y="325.12" smashed="yes">
<attribute name="NAME" x="528.32" y="328.422" size="1.778" layer="95"/>
<attribute name="VALUE" x="528.32" y="316.738" size="1.778" layer="96" align="top-left"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="3V3" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="VDD"/>
<pinref part="C1" gate="G$1" pin="2"/>
<pinref part="C2" gate="G$1" pin="2"/>
<pinref part="C3" gate="G$1" pin="2"/>
<pinref part="C4" gate="G$1" pin="2"/>
<pinref part="C5" gate="G$1" pin="2"/>
<pinref part="SUP6" gate="G$1" pin="3V3"/>
<wire x1="81.28" y1="391.16" x2="88.9" y2="391.16" width="0.1524" layer="91"/>
<wire x1="81.28" y1="391.16" x2="81.28" y2="411.48" width="0.1524" layer="91"/>
<wire x1="20.32" y1="411.48" x2="30.48" y2="411.48" width="0.1524" layer="91"/>
<wire x1="30.48" y1="411.48" x2="40.64" y2="411.48" width="0.1524" layer="91"/>
<wire x1="40.64" y1="411.48" x2="50.8" y2="411.48" width="0.1524" layer="91"/>
<wire x1="50.8" y1="411.48" x2="60.96" y2="411.48" width="0.1524" layer="91"/>
<wire x1="60.96" y1="411.48" x2="71.12" y2="411.48" width="0.1524" layer="91"/>
<wire x1="71.12" y1="411.48" x2="81.28" y2="411.48" width="0.1524" layer="91"/>
<wire x1="20.32" y1="411.48" x2="20.32" y2="414.02" width="0.1524" layer="91"/>
<junction x="30.48" y="411.48"/>
<junction x="40.64" y="411.48"/>
<junction x="50.8" y="411.48"/>
<junction x="60.96" y="411.48"/>
<junction x="71.12" y="411.48"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="VCI"/>
<pinref part="J2" gate="G$1" pin="VDDIO"/>
<pinref part="C16" gate="G$1" pin="2"/>
<pinref part="C17" gate="G$1" pin="2"/>
<pinref part="SUP25" gate="G$1" pin="3V3"/>
<wire x1="414.02" y1="391.16" x2="419.1" y2="391.16" width="0.1524" layer="91"/>
<wire x1="414.02" y1="388.62" x2="414.02" y2="391.16" width="0.1524" layer="91"/>
<wire x1="414.02" y1="388.62" x2="419.1" y2="388.62" width="0.1524" layer="91"/>
<wire x1="375.92" y1="388.62" x2="381" y2="388.62" width="0.1524" layer="91"/>
<wire x1="381" y1="388.62" x2="391.16" y2="388.62" width="0.1524" layer="91"/>
<wire x1="391.16" y1="388.62" x2="414.02" y2="388.62" width="0.1524" layer="91"/>
<wire x1="375.92" y1="388.62" x2="375.92" y2="391.16" width="0.1524" layer="91"/>
<junction x="381" y="388.62"/>
<junction x="414.02" y="388.62"/>
<junction x="391.16" y="388.62"/>
</segment>
<segment>
<pinref part="SUP26" gate="G$1" pin="3V3"/>
<pinref part="C18" gate="G$1" pin="2"/>
<pinref part="L5" gate="G$1" pin="1"/>
<wire x1="264.16" y1="401.32" x2="264.16" y2="403.86" width="0.1524" layer="91"/>
<wire x1="264.16" y1="401.32" x2="276.86" y2="401.32" width="0.1524" layer="91"/>
<junction x="264.16" y="401.32"/>
</segment>
<segment>
<pinref part="R47" gate="G$1" pin="2"/>
<pinref part="SUP39" gate="G$1" pin="3V3"/>
<wire x1="365.76" y1="335.28" x2="365.76" y2="337.82" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R48" gate="G$1" pin="2"/>
<pinref part="SUP40" gate="G$1" pin="3V3"/>
<wire x1="378.46" y1="335.28" x2="378.46" y2="337.82" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U11" gate="G$1" pin="VDD"/>
<pinref part="U11" gate="G$1" pin="WP_N"/>
<pinref part="U11" gate="G$1" pin="HOLD_N"/>
<pinref part="C53" gate="G$1" pin="2"/>
<pinref part="R55" gate="G$1" pin="2"/>
<pinref part="SUP42" gate="G$1" pin="3V3"/>
<wire x1="421.64" y1="325.12" x2="426.72" y2="325.12" width="0.1524" layer="91"/>
<wire x1="421.64" y1="322.58" x2="426.72" y2="322.58" width="0.1524" layer="91"/>
<wire x1="421.64" y1="320.04" x2="426.72" y2="320.04" width="0.1524" layer="91"/>
<wire x1="421.64" y1="320.04" x2="421.64" y2="322.58" width="0.1524" layer="91"/>
<wire x1="421.64" y1="322.58" x2="421.64" y2="325.12" width="0.1524" layer="91"/>
<wire x1="421.64" y1="325.12" x2="421.64" y2="335.28" width="0.1524" layer="91"/>
<wire x1="391.16" y1="335.28" x2="406.4" y2="335.28" width="0.1524" layer="91"/>
<wire x1="406.4" y1="335.28" x2="421.64" y2="335.28" width="0.1524" layer="91"/>
<wire x1="391.16" y1="335.28" x2="391.16" y2="337.82" width="0.1524" layer="91"/>
<junction x="421.64" y="325.12"/>
<junction x="391.16" y="335.28"/>
<junction x="421.64" y="322.58"/>
<junction x="406.4" y="335.28"/>
</segment>
<segment>
<pinref part="R6" gate="G$1" pin="2"/>
<pinref part="SUP48" gate="G$1" pin="3V3"/>
<wire x1="599.44" y1="416.56" x2="604.52" y2="416.56" width="0.1524" layer="91"/>
<wire x1="604.52" y1="416.56" x2="604.52" y2="419.1" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C31" gate="G$1" pin="2"/>
<pinref part="C32" gate="G$1" pin="2"/>
<pinref part="SUP58" gate="G$1" pin="3V3"/>
<wire x1="477.52" y1="325.12" x2="490.22" y2="325.12" width="0.1524" layer="91"/>
<wire x1="490.22" y1="325.12" x2="502.92" y2="325.12" width="0.1524" layer="91"/>
<wire x1="477.52" y1="325.12" x2="477.52" y2="327.66" width="0.1524" layer="91"/>
<junction x="490.22" y="325.12"/>
<wire x1="502.92" y1="325.12" x2="525.78" y2="325.12" width="0.1524" layer="91"/>
<junction x="502.92" y="325.12"/>
<pinref part="U3" gate="G$1" pin="VDD"/>
</segment>
<segment>
<pinref part="R7" gate="G$1" pin="2"/>
<pinref part="SUP60" gate="G$1" pin="3V3"/>
<wire x1="589.28" y1="335.28" x2="589.28" y2="337.82" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R8" gate="G$1" pin="2"/>
<pinref part="SUP61" gate="G$1" pin="3V3"/>
<wire x1="604.52" y1="335.28" x2="604.52" y2="337.82" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U9" gate="G$1" pin="VCCB"/>
<pinref part="SUP71" gate="G$1" pin="3V3"/>
<pinref part="R13" gate="G$1" pin="2"/>
<wire x1="271.78" y1="274.32" x2="279.4" y2="274.32" width="0.1524" layer="91"/>
<wire x1="279.4" y1="274.32" x2="279.4" y2="276.86" width="0.1524" layer="91"/>
<junction x="279.4" y="274.32"/>
</segment>
<segment>
<pinref part="U10" gate="G$1" pin="VCCB"/>
<pinref part="SUP74" gate="G$1" pin="3V3"/>
<wire x1="271.78" y1="248.92" x2="276.86" y2="248.92" width="0.1524" layer="91"/>
<wire x1="276.86" y1="248.92" x2="276.86" y2="251.46" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R49" gate="G$1" pin="2"/>
<pinref part="SUP75" gate="G$1" pin="3V3"/>
<wire x1="287.02" y1="248.92" x2="287.02" y2="251.46" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C50" gate="G$1" pin="2"/>
<pinref part="C51" gate="G$1" pin="2"/>
<pinref part="SUP87" gate="G$1" pin="3V3"/>
<wire x1="254" y1="170.18" x2="264.16" y2="170.18" width="0.1524" layer="91"/>
<wire x1="254" y1="170.18" x2="254" y2="172.72" width="0.1524" layer="91"/>
<junction x="254" y="170.18"/>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="VTREF"/>
<pinref part="SUP88" gate="G$1" pin="3V3"/>
<wire x1="345.44" y1="259.08" x2="353.06" y2="259.08" width="0.1524" layer="91"/>
<wire x1="345.44" y1="259.08" x2="345.44" y2="261.62" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C37" gate="G$1" pin="2"/>
<pinref part="SUP91" gate="G$1" pin="3V3"/>
<wire x1="345.44" y1="233.68" x2="345.44" y2="236.22" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R19" gate="G$1" pin="2"/>
<pinref part="SUP94" gate="G$1" pin="3V3"/>
<wire x1="396.24" y1="233.68" x2="396.24" y2="236.22" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SUP96" gate="G$1" pin="3V3"/>
<pinref part="R20" gate="G$1" pin="2"/>
<pinref part="R22" gate="G$1" pin="2"/>
<pinref part="R24" gate="G$1" pin="2"/>
<wire x1="523.24" y1="203.2" x2="523.24" y2="236.22" width="0.1524" layer="91"/>
<wire x1="523.24" y1="236.22" x2="523.24" y2="269.24" width="0.1524" layer="91"/>
<wire x1="523.24" y1="269.24" x2="523.24" y2="271.78" width="0.1524" layer="91"/>
<wire x1="515.62" y1="269.24" x2="523.24" y2="269.24" width="0.1524" layer="91"/>
<wire x1="515.62" y1="236.22" x2="523.24" y2="236.22" width="0.1524" layer="91"/>
<wire x1="515.62" y1="203.2" x2="523.24" y2="203.2" width="0.1524" layer="91"/>
<junction x="523.24" y="269.24"/>
<junction x="523.24" y="236.22"/>
</segment>
<segment>
<pinref part="U7" gate="G$1" pin="VOUT"/>
<pinref part="C45" gate="G$1" pin="2"/>
<pinref part="C46" gate="G$1" pin="2"/>
<pinref part="SUP128" gate="G$1" pin="3V3"/>
<wire x1="340.36" y1="91.44" x2="360.68" y2="91.44" width="0.1524" layer="91"/>
<wire x1="360.68" y1="91.44" x2="370.84" y2="91.44" width="0.1524" layer="91"/>
<wire x1="370.84" y1="91.44" x2="381" y2="91.44" width="0.1524" layer="91"/>
<wire x1="381" y1="91.44" x2="381" y2="93.98" width="0.1524" layer="91"/>
<junction x="360.68" y="91.44"/>
<junction x="370.84" y="91.44"/>
</segment>
<segment>
<pinref part="R42" gate="G$1" pin="2"/>
<pinref part="SUP141" gate="G$1" pin="3V3"/>
<wire x1="452.12" y1="76.2" x2="452.12" y2="78.74" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="TP1" gate="G$1" pin="1"/>
<wire x1="574.04" y1="124.46" x2="579.12" y2="124.46" width="0.1524" layer="91"/>
<label x="579.12" y="124.46" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q22" gate="G$1" pin="G"/>
<wire x1="556.26" y1="299.72" x2="553.72" y2="299.72" width="0.1524" layer="91"/>
<wire x1="553.72" y1="299.72" x2="553.72" y2="304.8" width="0.1524" layer="91"/>
<label x="553.72" y="304.8" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
<segment>
<pinref part="Q23" gate="G$1" pin="G"/>
<wire x1="601.98" y1="299.72" x2="599.44" y2="299.72" width="0.1524" layer="91"/>
<wire x1="599.44" y1="299.72" x2="599.44" y2="304.8" width="0.1524" layer="91"/>
<label x="599.44" y="304.8" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<pinref part="C1" gate="G$1" pin="1"/>
<pinref part="SUP1" gate="G$1" pin="GND"/>
<wire x1="30.48" y1="398.78" x2="30.48" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C2" gate="G$1" pin="1"/>
<pinref part="SUP2" gate="G$1" pin="GND"/>
<wire x1="40.64" y1="398.78" x2="40.64" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C3" gate="G$1" pin="1"/>
<pinref part="SUP3" gate="G$1" pin="GND"/>
<wire x1="50.8" y1="398.78" x2="50.8" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C4" gate="G$1" pin="1"/>
<pinref part="SUP4" gate="G$1" pin="GND"/>
<wire x1="60.96" y1="398.78" x2="60.96" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C5" gate="G$1" pin="1"/>
<pinref part="SUP5" gate="G$1" pin="GND"/>
<wire x1="71.12" y1="398.78" x2="71.12" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C6" gate="G$1" pin="1"/>
<pinref part="SUP7" gate="G$1" pin="GND"/>
<wire x1="157.48" y1="398.78" x2="157.48" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C7" gate="G$1" pin="1"/>
<pinref part="SUP8" gate="G$1" pin="GND"/>
<wire x1="187.96" y1="398.78" x2="187.96" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C8" gate="G$1" pin="1"/>
<pinref part="SUP9" gate="G$1" pin="GND"/>
<wire x1="198.12" y1="398.78" x2="198.12" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C9" gate="G$1" pin="1"/>
<pinref part="SUP10" gate="G$1" pin="GND"/>
<wire x1="208.28" y1="398.78" x2="208.28" y2="401.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Y1" gate="G$1" pin="GND"/>
<pinref part="SUP11" gate="G$1" pin="GND"/>
<wire x1="71.12" y1="365.76" x2="73.66" y2="365.76" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C10" gate="G$1" pin="1"/>
<pinref part="SUP12" gate="G$1" pin="GND"/>
<wire x1="78.74" y1="314.96" x2="78.74" y2="317.5" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U1" gate="G$1" pin="VSS_PA"/>
<pinref part="U1" gate="G$1" pin="VSS"/>
<pinref part="SUP13" gate="G$1" pin="GND"/>
<wire x1="83.82" y1="309.88" x2="88.9" y2="309.88" width="0.1524" layer="91"/>
<wire x1="83.82" y1="307.34" x2="83.82" y2="309.88" width="0.1524" layer="91"/>
<wire x1="83.82" y1="307.34" x2="88.9" y2="307.34" width="0.1524" layer="91"/>
<wire x1="83.82" y1="304.8" x2="83.82" y2="307.34" width="0.1524" layer="91"/>
<junction x="83.82" y="307.34"/>
</segment>
<segment>
<pinref part="SUP14" gate="G$1" pin="GND"/>
<wire x1="147.32" y1="297.18" x2="147.32" y2="299.72" width="0.1524" layer="91"/>
<pinref part="C11" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="SUP15" gate="G$1" pin="GND"/>
<wire x1="167.64" y1="297.18" x2="167.64" y2="299.72" width="0.1524" layer="91"/>
<pinref part="C12" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="SUP16" gate="G$1" pin="GND"/>
<wire x1="187.96" y1="297.18" x2="187.96" y2="299.72" width="0.1524" layer="91"/>
<pinref part="C13" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="C14" gate="G$1" pin="1"/>
<pinref part="SUP17" gate="G$1" pin="GND"/>
<wire x1="198.12" y1="297.18" x2="198.12" y2="299.72" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C15" gate="G$1" pin="1"/>
<pinref part="SUP18" gate="G$1" pin="GND"/>
<wire x1="220.98" y1="297.18" x2="220.98" y2="299.72" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="AE1" gate="G$1" pin="GND"/>
<pinref part="SUP19" gate="G$1" pin="GND"/>
<wire x1="236.22" y1="307.34" x2="236.22" y2="309.88" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="VSS"/>
<pinref part="SUP20" gate="G$1" pin="GND"/>
<wire x1="416.56" y1="393.7" x2="419.1" y2="393.7" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="BS1"/>
<pinref part="SUP21" gate="G$1" pin="GND"/>
<wire x1="416.56" y1="370.84" x2="419.1" y2="370.84" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="MP"/>
<pinref part="SUP22" gate="G$1" pin="GND"/>
<wire x1="416.56" y1="347.98" x2="419.1" y2="347.98" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C16" gate="G$1" pin="1"/>
<pinref part="SUP23" gate="G$1" pin="GND"/>
<wire x1="391.16" y1="375.92" x2="391.16" y2="378.46" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C17" gate="G$1" pin="1"/>
<pinref part="SUP24" gate="G$1" pin="GND"/>
<wire x1="381" y1="375.92" x2="381" y2="378.46" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C18" gate="G$1" pin="1"/>
<pinref part="SUP27" gate="G$1" pin="GND"/>
<wire x1="264.16" y1="388.62" x2="264.16" y2="391.16" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R3" gate="G$1" pin="1"/>
<pinref part="SUP28" gate="G$1" pin="GND"/>
<wire x1="292.1" y1="378.46" x2="292.1" y2="381" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R4" gate="G$1" pin="1"/>
<pinref part="SUP29" gate="G$1" pin="GND"/>
<wire x1="304.8" y1="365.76" x2="304.8" y2="368.3" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C19" gate="G$1" pin="1"/>
<pinref part="SUP30" gate="G$1" pin="GND"/>
<wire x1="363.22" y1="388.62" x2="363.22" y2="391.16" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="D2" gate="G$1" pin="C"/>
<pinref part="SUP31" gate="G$1" pin="GND"/>
<wire x1="322.58" y1="368.3" x2="322.58" y2="370.84" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C21" gate="G$1" pin="1"/>
<pinref part="SUP32" gate="G$1" pin="GND"/>
<wire x1="345.44" y1="373.38" x2="345.44" y2="375.92" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C22" gate="G$1" pin="1"/>
<pinref part="SUP33" gate="G$1" pin="GND"/>
<wire x1="269.24" y1="327.66" x2="269.24" y2="330.2" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C23" gate="G$1" pin="1"/>
<pinref part="SUP34" gate="G$1" pin="GND"/>
<wire x1="284.48" y1="327.66" x2="284.48" y2="330.2" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C24" gate="G$1" pin="1"/>
<pinref part="SUP35" gate="G$1" pin="GND"/>
<wire x1="299.72" y1="327.66" x2="299.72" y2="330.2" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C25" gate="G$1" pin="1"/>
<pinref part="SUP36" gate="G$1" pin="GND"/>
<wire x1="314.96" y1="327.66" x2="314.96" y2="330.2" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C26" gate="G$1" pin="1"/>
<pinref part="SUP37" gate="G$1" pin="GND"/>
<wire x1="330.2" y1="327.66" x2="330.2" y2="330.2" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C27" gate="G$1" pin="1"/>
<pinref part="SUP38" gate="G$1" pin="GND"/>
<wire x1="345.44" y1="327.66" x2="345.44" y2="330.2" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C53" gate="G$1" pin="1"/>
<pinref part="SUP41" gate="G$1" pin="GND"/>
<wire x1="406.4" y1="322.58" x2="406.4" y2="325.12" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U11" gate="G$1" pin="VSS"/>
<pinref part="SUP43" gate="G$1" pin="GND"/>
<wire x1="424.18" y1="302.26" x2="426.72" y2="302.26" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R5" gate="G$1" pin="1"/>
<pinref part="SUP46" gate="G$1" pin="GND"/>
<wire x1="495.3" y1="396.24" x2="497.84" y2="396.24" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SUP47" gate="G$1" pin="GND"/>
<wire x1="508" y1="391.16" x2="510.54" y2="391.16" width="0.1524" layer="91"/>
<pinref part="U2" gate="G$1" pin="VSS"/>
</segment>
<segment>
<pinref part="R51" gate="G$1" pin="1"/>
<pinref part="SUP51" gate="G$1" pin="GND"/>
<wire x1="581.66" y1="386.08" x2="581.66" y2="388.62" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q21" gate="G$1" pin="S"/>
<pinref part="SUP52" gate="G$1" pin="GND"/>
<wire x1="584.2" y1="403.86" x2="584.2" y2="406.4" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R52" gate="G$1" pin="1"/>
<pinref part="SUP53" gate="G$1" pin="GND"/>
<wire x1="607.06" y1="386.08" x2="607.06" y2="388.62" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q19" gate="G$1" pin="S"/>
<pinref part="SUP54" gate="G$1" pin="GND"/>
<wire x1="619.76" y1="391.16" x2="619.76" y2="393.7" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C31" gate="G$1" pin="1"/>
<pinref part="SUP56" gate="G$1" pin="GND"/>
<wire x1="502.92" y1="312.42" x2="502.92" y2="314.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C32" gate="G$1" pin="1"/>
<pinref part="SUP57" gate="G$1" pin="GND"/>
<wire x1="490.22" y1="312.42" x2="490.22" y2="314.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="J1" gate="G$1" pin="GND"/>
<pinref part="J1" gate="G$1" pin="SHIELD"/>
<pinref part="SUP63" gate="G$1" pin="GND"/>
<wire x1="38.1" y1="231.14" x2="43.18" y2="231.14" width="0.1524" layer="91"/>
<wire x1="43.18" y1="228.6" x2="43.18" y2="231.14" width="0.1524" layer="91"/>
<wire x1="38.1" y1="228.6" x2="43.18" y2="228.6" width="0.1524" layer="91"/>
<wire x1="43.18" y1="226.06" x2="43.18" y2="228.6" width="0.1524" layer="91"/>
<junction x="43.18" y="228.6"/>
</segment>
<segment>
<pinref part="R9" gate="G$1" pin="1"/>
<pinref part="SUP64" gate="G$1" pin="GND"/>
<wire x1="71.12" y1="210.82" x2="71.12" y2="213.36" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R10" gate="G$1" pin="1"/>
<pinref part="SUP65" gate="G$1" pin="GND"/>
<wire x1="86.36" y1="210.82" x2="86.36" y2="213.36" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="GND"/>
<pinref part="SUP67" gate="G$1" pin="GND"/>
<wire x1="96.52" y1="185.42" x2="101.6" y2="185.42" width="0.1524" layer="91"/>
<wire x1="101.6" y1="182.88" x2="101.6" y2="185.42" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="GND"/>
<pinref part="SUP69" gate="G$1" pin="GND"/>
<wire x1="185.42" y1="231.14" x2="190.5" y2="231.14" width="0.1524" layer="91"/>
<wire x1="185.42" y1="228.6" x2="185.42" y2="231.14" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U9" gate="G$1" pin="GND"/>
<pinref part="SUP70" gate="G$1" pin="GND"/>
<wire x1="243.84" y1="259.08" x2="246.38" y2="259.08" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U10" gate="G$1" pin="DIR"/>
<pinref part="SUP72" gate="G$1" pin="GND"/>
<wire x1="243.84" y1="243.84" x2="246.38" y2="243.84" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U10" gate="G$1" pin="GND"/>
<pinref part="SUP73" gate="G$1" pin="GND"/>
<wire x1="243.84" y1="233.68" x2="246.38" y2="233.68" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C33" gate="G$1" pin="1"/>
<pinref part="SUP76" gate="G$1" pin="GND"/>
<wire x1="142.24" y1="185.42" x2="142.24" y2="187.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C34" gate="G$1" pin="1"/>
<pinref part="SUP77" gate="G$1" pin="GND"/>
<wire x1="152.4" y1="185.42" x2="152.4" y2="187.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C35" gate="G$1" pin="1"/>
<pinref part="SUP79" gate="G$1" pin="GND"/>
<wire x1="167.64" y1="185.42" x2="167.64" y2="187.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C36" gate="G$1" pin="1"/>
<pinref part="SUP80" gate="G$1" pin="GND"/>
<wire x1="177.8" y1="185.42" x2="177.8" y2="187.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C48" gate="G$1" pin="1"/>
<pinref part="SUP81" gate="G$1" pin="GND"/>
<wire x1="187.96" y1="185.42" x2="187.96" y2="187.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C49" gate="G$1" pin="1"/>
<pinref part="SUP82" gate="G$1" pin="GND"/>
<wire x1="198.12" y1="185.42" x2="198.12" y2="187.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R16" gate="G$1" pin="1"/>
<pinref part="SUP84" gate="G$1" pin="GND"/>
<wire x1="223.52" y1="170.18" x2="223.52" y2="172.72" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C50" gate="G$1" pin="1"/>
<pinref part="SUP85" gate="G$1" pin="GND"/>
<wire x1="254" y1="157.48" x2="254" y2="160.02" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C51" gate="G$1" pin="1"/>
<pinref part="SUP86" gate="G$1" pin="GND"/>
<wire x1="264.16" y1="157.48" x2="264.16" y2="160.02" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="GND"/>
<pinref part="SUP89" gate="G$1" pin="GND"/>
<wire x1="378.46" y1="254" x2="383.54" y2="254" width="0.1524" layer="91"/>
<wire x1="383.54" y1="251.46" x2="383.54" y2="254" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SW_RST" gate="G$1" pin="1"/>
<pinref part="SUP90" gate="G$1" pin="GND"/>
<wire x1="330.2" y1="210.82" x2="330.2" y2="213.36" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="D13" gate="G$1" pin="A"/>
<pinref part="SUP92" gate="G$1" pin="GND"/>
<wire x1="340.36" y1="208.28" x2="340.36" y2="210.82" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SW_BOOT" gate="G$1" pin="1"/>
<pinref part="SUP93" gate="G$1" pin="GND"/>
<wire x1="381" y1="210.82" x2="381" y2="213.36" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R21" gate="G$1" pin="1"/>
<pinref part="SUP97" gate="G$1" pin="GND"/>
<wire x1="480.06" y1="246.38" x2="480.06" y2="248.92" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q12" gate="G$1" pin="S"/>
<pinref part="SUP98" gate="G$1" pin="GND"/>
<wire x1="497.84" y1="251.46" x2="497.84" y2="254" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R23" gate="G$1" pin="1"/>
<pinref part="SUP99" gate="G$1" pin="GND"/>
<wire x1="480.06" y1="213.36" x2="480.06" y2="215.9" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q13" gate="G$1" pin="S"/>
<pinref part="SUP100" gate="G$1" pin="GND"/>
<wire x1="497.84" y1="218.44" x2="497.84" y2="220.98" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R25" gate="G$1" pin="1"/>
<pinref part="SUP101" gate="G$1" pin="GND"/>
<wire x1="480.06" y1="180.34" x2="480.06" y2="182.88" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q14" gate="G$1" pin="S"/>
<pinref part="SUP102" gate="G$1" pin="GND"/>
<wire x1="497.84" y1="185.42" x2="497.84" y2="187.96" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q7" gate="G$1" pin="S"/>
<pinref part="SUP104" gate="G$1" pin="GND"/>
<wire x1="574.04" y1="220.98" x2="574.04" y2="223.52" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R27" gate="G$1" pin="1"/>
<pinref part="SUP105" gate="G$1" pin="GND"/>
<wire x1="558.8" y1="215.9" x2="558.8" y2="218.44" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C38" gate="G$1" pin="1"/>
<pinref part="SUP106" gate="G$1" pin="GND"/>
<wire x1="599.44" y1="210.82" x2="599.44" y2="213.36" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R29" gate="G$1" pin="1"/>
<pinref part="SUP107" gate="G$1" pin="GND"/>
<wire x1="589.28" y1="208.28" x2="589.28" y2="210.82" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C39" gate="G$1" pin="1"/>
<pinref part="SUP109" gate="G$1" pin="GND"/>
<wire x1="76.2" y1="104.14" x2="76.2" y2="106.68" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R32" gate="G$1" pin="1"/>
<pinref part="SUP110" gate="G$1" pin="GND"/>
<wire x1="60.96" y1="66.04" x2="60.96" y2="68.58" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C40" gate="G$1" pin="1"/>
<pinref part="SUP111" gate="G$1" pin="GND"/>
<wire x1="78.74" y1="78.74" x2="78.74" y2="81.28" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="CONF"/>
<pinref part="U6" gate="G$1" pin="LDO1_EN"/>
<pinref part="U6" gate="G$1" pin="LDO2_EN"/>
<pinref part="U6" gate="G$1" pin="GND"/>
<pinref part="SUP112" gate="G$1" pin="GND"/>
<wire x1="91.44" y1="86.36" x2="96.52" y2="86.36" width="0.1524" layer="91"/>
<wire x1="91.44" y1="83.82" x2="96.52" y2="83.82" width="0.1524" layer="91"/>
<wire x1="91.44" y1="81.28" x2="96.52" y2="81.28" width="0.1524" layer="91"/>
<wire x1="91.44" y1="76.2" x2="96.52" y2="76.2" width="0.1524" layer="91"/>
<wire x1="91.44" y1="76.2" x2="91.44" y2="81.28" width="0.1524" layer="91"/>
<wire x1="91.44" y1="81.28" x2="91.44" y2="83.82" width="0.1524" layer="91"/>
<wire x1="91.44" y1="83.82" x2="91.44" y2="86.36" width="0.1524" layer="91"/>
<wire x1="91.44" y1="73.66" x2="91.44" y2="76.2" width="0.1524" layer="91"/>
<junction x="91.44" y="76.2"/>
<junction x="91.44" y="83.82"/>
<junction x="91.44" y="81.28"/>
</segment>
<segment>
<pinref part="R35" gate="G$1" pin="1"/>
<pinref part="SUP113" gate="G$1" pin="GND"/>
<wire x1="167.64" y1="78.74" x2="167.64" y2="81.28" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C41" gate="G$1" pin="1"/>
<pinref part="SUP114" gate="G$1" pin="GND"/>
<wire x1="182.88" y1="104.14" x2="182.88" y2="106.68" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C42" gate="G$1" pin="1"/>
<pinref part="SUP115" gate="G$1" pin="GND"/>
<wire x1="33.02" y1="27.94" x2="33.02" y2="30.48" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="BATT-" gate="G$1" pin="1"/>
<pinref part="SUP116" gate="G$1" pin="GND"/>
<wire x1="20.32" y1="20.32" x2="25.4" y2="20.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SOLAR-" gate="G$1" pin="1"/>
<pinref part="SUP117" gate="G$1" pin="GND"/>
<wire x1="76.2" y1="20.32" x2="81.28" y2="20.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q16" gate="G$1" pin="S"/>
<pinref part="SUP118" gate="G$1" pin="GND"/>
<wire x1="147.32" y1="7.62" x2="147.32" y2="10.16" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q17" gate="G$1" pin="S"/>
<pinref part="SUP119" gate="G$1" pin="GND"/>
<wire x1="106.68" y1="7.62" x2="106.68" y2="10.16" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C43" gate="G$1" pin="1"/>
<pinref part="SUP122" gate="G$1" pin="GND"/>
<wire x1="284.48" y1="93.98" x2="284.48" y2="96.52" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C44" gate="G$1" pin="1"/>
<pinref part="SUP123" gate="G$1" pin="GND"/>
<wire x1="294.64" y1="93.98" x2="294.64" y2="96.52" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U7" gate="G$1" pin="VSEL"/>
<pinref part="SUP124" gate="G$1" pin="GND"/>
<wire x1="317.5" y1="101.6" x2="320.04" y2="101.6" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U7" gate="G$1" pin="AGND"/>
<pinref part="U7" gate="G$1" pin="PGND"/>
<pinref part="SUP125" gate="G$1" pin="GND"/>
<wire x1="314.96" y1="88.9" x2="320.04" y2="88.9" width="0.1524" layer="91"/>
<wire x1="314.96" y1="86.36" x2="314.96" y2="88.9" width="0.1524" layer="91"/>
<wire x1="314.96" y1="86.36" x2="320.04" y2="86.36" width="0.1524" layer="91"/>
<wire x1="314.96" y1="83.82" x2="314.96" y2="86.36" width="0.1524" layer="91"/>
<junction x="314.96" y="86.36"/>
</segment>
<segment>
<pinref part="C45" gate="G$1" pin="1"/>
<pinref part="SUP126" gate="G$1" pin="GND"/>
<wire x1="360.68" y1="78.74" x2="360.68" y2="81.28" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C46" gate="G$1" pin="1"/>
<pinref part="SUP127" gate="G$1" pin="GND"/>
<wire x1="370.84" y1="78.74" x2="370.84" y2="81.28" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C47" gate="G$1" pin="1"/>
<pinref part="SUP129" gate="G$1" pin="GND"/>
<wire x1="416.56" y1="99.06" x2="416.56" y2="101.6" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R36" gate="G$1" pin="1"/>
<pinref part="SUP131" gate="G$1" pin="GND"/>
<wire x1="436.88" y1="91.44" x2="436.88" y2="93.98" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U8" gate="G$1" pin="GND"/>
<pinref part="SUP132" gate="G$1" pin="GND"/>
<wire x1="444.5" y1="99.06" x2="447.04" y2="99.06" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R37" gate="G$1" pin="1"/>
<pinref part="SUP133" gate="G$1" pin="GND"/>
<wire x1="530.86" y1="96.52" x2="530.86" y2="99.06" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R38" gate="G$1" pin="1"/>
<pinref part="SUP134" gate="G$1" pin="GND"/>
<wire x1="487.68" y1="78.74" x2="487.68" y2="81.28" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R43" gate="G$1" pin="1"/>
<pinref part="SUP135" gate="G$1" pin="GND"/>
<wire x1="472.44" y1="17.78" x2="472.44" y2="20.32" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q10" gate="G$1" pin="S"/>
<pinref part="SUP136" gate="G$1" pin="GND"/>
<wire x1="487.68" y1="22.86" x2="487.68" y2="25.4" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="R41" gate="G$1" pin="1"/>
<pinref part="SUP139" gate="G$1" pin="GND"/>
<wire x1="421.64" y1="43.18" x2="421.64" y2="45.72" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="Q9" gate="G$1" pin="S"/>
<pinref part="SUP140" gate="G$1" pin="GND"/>
<wire x1="452.12" y1="50.8" x2="452.12" y2="53.34" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="TP11" gate="G$1" pin="1"/>
<pinref part="SUP142" gate="G$1" pin="GND"/>
<wire x1="574.04" y1="48.26" x2="579.12" y2="48.26" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C54" gate="G$1" pin="1"/>
<wire x1="477.52" y1="391.16" x2="477.52" y2="388.62" width="0.1524" layer="91"/>
<wire x1="477.52" y1="388.62" x2="487.68" y2="388.62" width="0.1524" layer="91"/>
<pinref part="C28" gate="G$1" pin="1"/>
<pinref part="SUP44" gate="G$1" pin="GND"/>
<wire x1="487.68" y1="388.62" x2="487.68" y2="391.16" width="0.1524" layer="91"/>
<junction x="487.68" y="388.62"/>
</segment>
<segment>
<wire x1="535.94" y1="373.38" x2="541.02" y2="373.38" width="0.1524" layer="91"/>
<label x="541.02" y="373.38" size="1.27" layer="95" xref="yes"/>
<pinref part="R57" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="VSS"/>
<wire x1="525.78" y1="320.04" x2="513.08" y2="320.04" width="0.1524" layer="91"/>
<wire x1="513.08" y1="320.04" x2="513.08" y2="309.88" width="0.1524" layer="91"/>
<pinref part="SUP59" gate="G$1" pin="GND"/>
</segment>
</net>
<net name="DCC" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="DCC"/>
<wire x1="83.82" y1="386.08" x2="88.9" y2="386.08" width="0.1524" layer="91"/>
<label x="83.82" y="386.08" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="L1" gate="G$1" pin="1"/>
<wire x1="137.16" y1="411.48" x2="142.24" y2="411.48" width="0.1524" layer="91"/>
<label x="137.16" y="411.48" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="DECD" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="DECD"/>
<wire x1="83.82" y1="381" x2="88.9" y2="381" width="0.1524" layer="91"/>
<label x="83.82" y="381" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="L1" gate="G$1" pin="2"/>
<pinref part="C6" gate="G$1" pin="2"/>
<pinref part="FB1" gate="G$1" pin="1"/>
<wire x1="152.4" y1="411.48" x2="157.48" y2="411.48" width="0.1524" layer="91"/>
<wire x1="157.48" y1="411.48" x2="165.1" y2="411.48" width="0.1524" layer="91"/>
<wire x1="165.1" y1="411.48" x2="172.72" y2="411.48" width="0.1524" layer="91"/>
<wire x1="165.1" y1="411.48" x2="165.1" y2="416.56" width="0.1524" layer="91"/>
<junction x="157.48" y="411.48"/>
<junction x="165.1" y="411.48"/>
<label x="165.1" y="416.56" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="DECA" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="DECA"/>
<pinref part="U1" gate="G$1" pin="DECRF"/>
<wire x1="83.82" y1="378.46" x2="88.9" y2="378.46" width="0.1524" layer="91"/>
<wire x1="83.82" y1="375.92" x2="83.82" y2="378.46" width="0.1524" layer="91"/>
<wire x1="83.82" y1="375.92" x2="88.9" y2="375.92" width="0.1524" layer="91"/>
<label x="83.82" y="378.46" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="FB1" gate="G$1" pin="2"/>
<pinref part="C7" gate="G$1" pin="2"/>
<pinref part="C8" gate="G$1" pin="2"/>
<pinref part="C9" gate="G$1" pin="2"/>
<wire x1="182.88" y1="411.48" x2="187.96" y2="411.48" width="0.1524" layer="91"/>
<wire x1="187.96" y1="411.48" x2="198.12" y2="411.48" width="0.1524" layer="91"/>
<wire x1="198.12" y1="411.48" x2="208.28" y2="411.48" width="0.1524" layer="91"/>
<wire x1="208.28" y1="411.48" x2="218.44" y2="411.48" width="0.1524" layer="91"/>
<junction x="198.12" y="411.48"/>
<junction x="208.28" y="411.48"/>
<junction x="187.96" y="411.48"/>
<label x="218.44" y="411.48" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="XC1" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="XC1"/>
<pinref part="Y1" gate="G$1" pin="1"/>
<wire x1="78.74" y1="370.84" x2="88.9" y2="370.84" width="0.1524" layer="91"/>
</segment>
</net>
<net name="XC2" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="XC2"/>
<pinref part="Y1" gate="G$1" pin="2"/>
<wire x1="78.74" y1="360.68" x2="88.9" y2="360.68" width="0.1524" layer="91"/>
</segment>
</net>
<net name="XL1" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.00/XL1"/>
<pinref part="Y2" gate="G$1" pin="2"/>
<wire x1="78.74" y1="353.06" x2="88.9" y2="353.06" width="0.1524" layer="91"/>
</segment>
</net>
<net name="XL2" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.01/XL2"/>
<pinref part="Y2" gate="G$1" pin="1"/>
<wire x1="78.74" y1="342.9" x2="88.9" y2="342.9" width="0.1524" layer="91"/>
</segment>
</net>
<net name="SWDIO" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="SWDIO"/>
<wire x1="83.82" y1="335.28" x2="88.9" y2="335.28" width="0.1524" layer="91"/>
<label x="83.82" y="335.28" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="SWDIO"/>
<wire x1="347.98" y1="256.54" x2="353.06" y2="256.54" width="0.1524" layer="91"/>
<label x="347.98" y="256.54" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="SWDCLK" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="SWDCLK"/>
<wire x1="83.82" y1="332.74" x2="88.9" y2="332.74" width="0.1524" layer="91"/>
<label x="83.82" y="332.74" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="SWCLK"/>
<wire x1="378.46" y1="259.08" x2="383.54" y2="259.08" width="0.1524" layer="91"/>
<label x="383.54" y="259.08" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="NRESET_MCU" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="NRESET"/>
<pinref part="C10" gate="G$1" pin="2"/>
<pinref part="R1" gate="G$1" pin="2"/>
<wire x1="73.66" y1="327.66" x2="78.74" y2="327.66" width="0.1524" layer="91"/>
<wire x1="78.74" y1="327.66" x2="88.9" y2="327.66" width="0.1524" layer="91"/>
<junction x="78.74" y="327.66"/>
</segment>
</net>
<net name="NRESET" class="0">
<segment>
<pinref part="R1" gate="G$1" pin="1"/>
<wire x1="58.42" y1="327.66" x2="63.5" y2="327.66" width="0.1524" layer="91"/>
<label x="58.42" y="327.66" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="D11" gate="G$1" pin="A"/>
<wire x1="289.56" y1="231.14" x2="292.1" y2="231.14" width="0.1524" layer="91"/>
<label x="292.1" y="231.14" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="NRESET"/>
<wire x1="347.98" y1="254" x2="353.06" y2="254" width="0.1524" layer="91"/>
<label x="347.98" y="254" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="SW_RST" gate="G$1" pin="2"/>
<pinref part="C37" gate="G$1" pin="1"/>
<pinref part="D13" gate="G$1" pin="C"/>
<wire x1="330.2" y1="223.52" x2="340.36" y2="223.52" width="0.1524" layer="91"/>
<wire x1="340.36" y1="223.52" x2="345.44" y2="223.52" width="0.1524" layer="91"/>
<wire x1="345.44" y1="223.52" x2="355.6" y2="223.52" width="0.1524" layer="91"/>
<wire x1="340.36" y1="220.98" x2="340.36" y2="223.52" width="0.1524" layer="91"/>
<junction x="345.44" y="223.52"/>
<junction x="340.36" y="223.52"/>
<label x="355.6" y="223.52" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="EPD_BUSY" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P0.00"/>
<wire x1="124.46" y1="391.16" x2="129.54" y2="391.16" width="0.1524" layer="91"/>
<label x="129.54" y="391.16" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="BUSY"/>
<wire x1="411.48" y1="373.38" x2="419.1" y2="373.38" width="0.1524" layer="91"/>
<label x="411.48" y="373.38" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="RTC_INT" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P0.01"/>
<wire x1="124.46" y1="388.62" x2="129.54" y2="388.62" width="0.1524" layer="91"/>
<label x="129.54" y="388.62" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R6" gate="G$1" pin="1"/>
<pinref part="Q21" gate="G$1" pin="D"/>
<wire x1="584.2" y1="416.56" x2="589.28" y2="416.56" width="0.1524" layer="91"/>
<wire x1="579.12" y1="416.56" x2="584.2" y2="416.56" width="0.1524" layer="91"/>
<junction x="584.2" y="416.56"/>
<label x="579.12" y="416.56" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="BOOT" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P0.02"/>
<wire x1="124.46" y1="386.08" x2="129.54" y2="386.08" width="0.1524" layer="91"/>
<label x="129.54" y="386.08" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="D12" gate="G$1" pin="A"/>
<wire x1="289.56" y1="195.58" x2="292.1" y2="195.58" width="0.1524" layer="91"/>
<label x="292.1" y="195.58" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="SW_BOOT" gate="G$1" pin="2"/>
<pinref part="R19" gate="G$1" pin="1"/>
<wire x1="381" y1="223.52" x2="396.24" y2="223.52" width="0.1524" layer="91"/>
<wire x1="396.24" y1="223.52" x2="411.48" y2="223.52" width="0.1524" layer="91"/>
<junction x="396.24" y="223.52"/>
<label x="411.48" y="223.52" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="TPL_DONE" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P0.03"/>
<wire x1="124.46" y1="383.54" x2="129.54" y2="383.54" width="0.1524" layer="91"/>
<label x="129.54" y="383.54" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R43" gate="G$1" pin="2"/>
<pinref part="Q10" gate="G$1" pin="G"/>
<wire x1="467.36" y1="30.48" x2="472.44" y2="30.48" width="0.1524" layer="91"/>
<wire x1="472.44" y1="30.48" x2="480.06" y2="30.48" width="0.1524" layer="91"/>
<junction x="472.44" y="30.48"/>
<label x="467.36" y="30.48" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="TP6" gate="G$1" pin="1"/>
<wire x1="574.04" y1="86.36" x2="579.12" y2="86.36" width="0.1524" layer="91"/>
<label x="579.12" y="86.36" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="BAT_MEAS_EN" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P0.04"/>
<wire x1="124.46" y1="381" x2="129.54" y2="381" width="0.1524" layer="91"/>
<label x="129.54" y="381" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q7" gate="G$1" pin="G"/>
<pinref part="R27" gate="G$1" pin="2"/>
<wire x1="558.8" y1="228.6" x2="566.42" y2="228.6" width="0.1524" layer="91"/>
<wire x1="558.8" y1="228.6" x2="558.8" y2="233.68" width="0.1524" layer="91"/>
<junction x="558.8" y="228.6"/>
<label x="558.8" y="233.68" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="UART_TX" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.04/AIN0"/>
<wire x1="124.46" y1="370.84" x2="129.54" y2="370.84" width="0.1524" layer="91"/>
<label x="129.54" y="370.84" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="U10" gate="G$1" pin="B"/>
<pinref part="R49" gate="G$1" pin="1"/>
<wire x1="271.78" y1="238.76" x2="287.02" y2="238.76" width="0.1524" layer="91"/>
<wire x1="287.02" y1="238.76" x2="294.64" y2="238.76" width="0.1524" layer="91"/>
<junction x="287.02" y="238.76"/>
<label x="294.64" y="238.76" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="TP7" gate="G$1" pin="1"/>
<wire x1="574.04" y1="78.74" x2="579.12" y2="78.74" width="0.1524" layer="91"/>
<label x="579.12" y="78.74" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="UART_RX" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.05/AIN1"/>
<wire x1="124.46" y1="368.3" x2="129.54" y2="368.3" width="0.1524" layer="91"/>
<label x="129.54" y="368.3" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R54" gate="G$1" pin="2"/>
<wire x1="294.64" y1="264.16" x2="297.18" y2="264.16" width="0.1524" layer="91"/>
<label x="297.18" y="264.16" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="TP8" gate="G$1" pin="1"/>
<wire x1="574.04" y1="71.12" x2="579.12" y2="71.12" width="0.1524" layer="91"/>
<label x="579.12" y="71.12" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="BAT_ADC" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.06/AIN2"/>
<wire x1="124.46" y1="365.76" x2="129.54" y2="365.76" width="0.1524" layer="91"/>
<label x="129.54" y="365.76" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R28" gate="G$1" pin="1"/>
<pinref part="C38" gate="G$1" pin="2"/>
<pinref part="R29" gate="G$1" pin="2"/>
<wire x1="589.28" y1="220.98" x2="589.28" y2="223.52" width="0.1524" layer="91"/>
<wire x1="589.28" y1="223.52" x2="589.28" y2="226.06" width="0.1524" layer="91"/>
<wire x1="589.28" y1="223.52" x2="599.44" y2="223.52" width="0.1524" layer="91"/>
<wire x1="599.44" y1="223.52" x2="609.6" y2="223.52" width="0.1524" layer="91"/>
<junction x="599.44" y="223.52"/>
<junction x="589.28" y="223.52"/>
<label x="609.6" y="223.52" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="I2C_SDA" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.07/AIN3"/>
<wire x1="124.46" y1="363.22" x2="129.54" y2="363.22" width="0.1524" layer="91"/>
<label x="129.54" y="363.22" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<wire x1="546.1" y1="322.58" x2="551.18" y2="322.58" width="0.1524" layer="91"/>
<label x="551.18" y="322.58" size="1.27" layer="95" xref="yes"/>
<pinref part="U3" gate="G$1" pin="SDA"/>
</segment>
<segment>
<pinref part="R8" gate="G$1" pin="1"/>
<wire x1="604.52" y1="322.58" x2="604.52" y2="325.12" width="0.1524" layer="91"/>
<label x="604.52" y="322.58" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="U7" gate="G$1" pin="SDA"/>
<wire x1="314.96" y1="93.98" x2="320.04" y2="93.98" width="0.1524" layer="91"/>
<label x="314.96" y="93.98" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="TP9" gate="G$1" pin="1"/>
<wire x1="574.04" y1="63.5" x2="579.12" y2="63.5" width="0.1524" layer="91"/>
<label x="579.12" y="63.5" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q23" gate="G$1" pin="S"/>
<wire x1="609.6" y1="294.64" x2="609.6" y2="292.1" width="0.1524" layer="91"/>
<wire x1="609.6" y1="292.1" x2="617.22" y2="292.1" width="0.1524" layer="91"/>
<label x="617.22" y="292.1" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="I2C_SCL" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.08"/>
<wire x1="124.46" y1="360.68" x2="129.54" y2="360.68" width="0.1524" layer="91"/>
<label x="129.54" y="360.68" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<wire x1="546.1" y1="325.12" x2="551.18" y2="325.12" width="0.1524" layer="91"/>
<label x="551.18" y="325.12" size="1.27" layer="95" xref="yes"/>
<pinref part="U3" gate="G$1" pin="SCL"/>
</segment>
<segment>
<pinref part="R7" gate="G$1" pin="1"/>
<wire x1="589.28" y1="322.58" x2="589.28" y2="325.12" width="0.1524" layer="91"/>
<label x="589.28" y="322.58" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="U7" gate="G$1" pin="SCL"/>
<wire x1="314.96" y1="96.52" x2="320.04" y2="96.52" width="0.1524" layer="91"/>
<label x="314.96" y="96.52" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="TP10" gate="G$1" pin="1"/>
<wire x1="574.04" y1="55.88" x2="579.12" y2="55.88" width="0.1524" layer="91"/>
<label x="579.12" y="55.88" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q22" gate="G$1" pin="S"/>
<wire x1="563.88" y1="294.64" x2="563.88" y2="292.1" width="0.1524" layer="91"/>
<wire x1="563.88" y1="292.1" x2="571.5" y2="292.1" width="0.1524" layer="91"/>
<label x="571.5" y="292.1" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="BTN0_N" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.09"/>
<wire x1="124.46" y1="358.14" x2="129.54" y2="358.14" width="0.1524" layer="91"/>
<label x="129.54" y="358.14" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R20" gate="G$1" pin="1"/>
<pinref part="Q12" gate="G$1" pin="D"/>
<wire x1="497.84" y1="264.16" x2="497.84" y2="269.24" width="0.1524" layer="91"/>
<wire x1="497.84" y1="269.24" x2="505.46" y2="269.24" width="0.1524" layer="91"/>
<wire x1="492.76" y1="269.24" x2="497.84" y2="269.24" width="0.1524" layer="91"/>
<junction x="497.84" y="269.24"/>
<label x="492.76" y="269.24" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="BTN1_N" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.10"/>
<wire x1="124.46" y1="355.6" x2="129.54" y2="355.6" width="0.1524" layer="91"/>
<label x="129.54" y="355.6" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R22" gate="G$1" pin="1"/>
<pinref part="Q13" gate="G$1" pin="D"/>
<wire x1="497.84" y1="231.14" x2="497.84" y2="236.22" width="0.1524" layer="91"/>
<wire x1="497.84" y1="236.22" x2="505.46" y2="236.22" width="0.1524" layer="91"/>
<wire x1="492.76" y1="236.22" x2="497.84" y2="236.22" width="0.1524" layer="91"/>
<junction x="497.84" y="236.22"/>
<label x="492.76" y="236.22" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="BTN2_N" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P1.11/AIN4"/>
<wire x1="124.46" y1="353.06" x2="129.54" y2="353.06" width="0.1524" layer="91"/>
<label x="129.54" y="353.06" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R24" gate="G$1" pin="1"/>
<pinref part="Q14" gate="G$1" pin="D"/>
<wire x1="497.84" y1="198.12" x2="497.84" y2="203.2" width="0.1524" layer="91"/>
<wire x1="497.84" y1="203.2" x2="505.46" y2="203.2" width="0.1524" layer="91"/>
<wire x1="492.76" y1="203.2" x2="497.84" y2="203.2" width="0.1524" layer="91"/>
<junction x="497.84" y="203.2"/>
<label x="492.76" y="203.2" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="EPD_DC" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.00"/>
<wire x1="124.46" y1="340.36" x2="129.54" y2="340.36" width="0.1524" layer="91"/>
<label x="129.54" y="340.36" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="DC"/>
<wire x1="411.48" y1="378.46" x2="419.1" y2="378.46" width="0.1524" layer="91"/>
<label x="411.48" y="378.46" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="EPD_SCK" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.01"/>
<wire x1="124.46" y1="337.82" x2="129.54" y2="337.82" width="0.1524" layer="91"/>
<label x="129.54" y="337.82" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="SCL"/>
<wire x1="411.48" y1="383.54" x2="419.1" y2="383.54" width="0.1524" layer="91"/>
<label x="411.48" y="383.54" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="U11" gate="G$1" pin="SCK"/>
<wire x1="421.64" y1="312.42" x2="426.72" y2="312.42" width="0.1524" layer="91"/>
<label x="421.64" y="312.42" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="EPD_MOSI" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.02"/>
<wire x1="124.46" y1="335.28" x2="129.54" y2="335.28" width="0.1524" layer="91"/>
<label x="129.54" y="335.28" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="SDA"/>
<wire x1="411.48" y1="386.08" x2="419.1" y2="386.08" width="0.1524" layer="91"/>
<label x="411.48" y="386.08" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="U11" gate="G$1" pin="SI"/>
<wire x1="421.64" y1="309.88" x2="426.72" y2="309.88" width="0.1524" layer="91"/>
<label x="421.64" y="309.88" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="EPD_RST" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.03"/>
<wire x1="124.46" y1="332.74" x2="129.54" y2="332.74" width="0.1524" layer="91"/>
<label x="129.54" y="332.74" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="RES_N"/>
<wire x1="411.48" y1="375.92" x2="419.1" y2="375.92" width="0.1524" layer="91"/>
<label x="411.48" y="375.92" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="R48" gate="G$1" pin="1"/>
<wire x1="378.46" y1="322.58" x2="378.46" y2="325.12" width="0.1524" layer="91"/>
<label x="378.46" y="322.58" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
</net>
<net name="FRAM_MISO" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.04"/>
<wire x1="124.46" y1="330.2" x2="129.54" y2="330.2" width="0.1524" layer="91"/>
<label x="129.54" y="330.2" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="U11" gate="G$1" pin="SO"/>
<wire x1="421.64" y1="307.34" x2="426.72" y2="307.34" width="0.1524" layer="91"/>
<label x="421.64" y="307.34" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="EPD_CS" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.05"/>
<wire x1="124.46" y1="327.66" x2="129.54" y2="327.66" width="0.1524" layer="91"/>
<label x="129.54" y="327.66" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="CS_N"/>
<wire x1="411.48" y1="381" x2="419.1" y2="381" width="0.1524" layer="91"/>
<label x="411.48" y="381" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="R47" gate="G$1" pin="1"/>
<wire x1="365.76" y1="322.58" x2="365.76" y2="325.12" width="0.1524" layer="91"/>
<label x="365.76" y="322.58" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
</net>
<net name="FRAM_CS" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.06"/>
<wire x1="124.46" y1="325.12" x2="129.54" y2="325.12" width="0.1524" layer="91"/>
<label x="129.54" y="325.12" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R55" gate="G$1" pin="1"/>
<wire x1="391.16" y1="322.58" x2="391.16" y2="325.12" width="0.1524" layer="91"/>
<label x="391.16" y="322.58" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="U11" gate="G$1" pin="CS_N"/>
<wire x1="421.64" y1="314.96" x2="426.72" y2="314.96" width="0.1524" layer="91"/>
<label x="421.64" y="314.96" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="SWO" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.07/SWO"/>
<wire x1="124.46" y1="322.58" x2="129.54" y2="322.58" width="0.1524" layer="91"/>
<label x="129.54" y="322.58" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="SWO"/>
<wire x1="378.46" y1="256.54" x2="383.54" y2="256.54" width="0.1524" layer="91"/>
<label x="383.54" y="256.54" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="USB_DET_N" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.08"/>
<wire x1="124.46" y1="320.04" x2="129.54" y2="320.04" width="0.1524" layer="91"/>
<label x="129.54" y="320.04" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q9" gate="G$1" pin="D"/>
<pinref part="R42" gate="G$1" pin="1"/>
<wire x1="452.12" y1="63.5" x2="452.12" y2="66.04" width="0.1524" layer="91"/>
<wire x1="452.12" y1="66.04" x2="459.74" y2="66.04" width="0.1524" layer="91"/>
<junction x="452.12" y="66.04"/>
<label x="459.74" y="66.04" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="BATT_CONN_N" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.09"/>
<wire x1="124.46" y1="317.5" x2="129.54" y2="317.5" width="0.1524" layer="91"/>
<label x="129.54" y="317.5" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="BATT_CONN"/>
<wire x1="127" y1="88.9" x2="132.08" y2="88.9" width="0.1524" layer="91"/>
<label x="132.08" y="88.9" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="CHG_N" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="P2.10"/>
<wire x1="124.46" y1="314.96" x2="129.54" y2="314.96" width="0.1524" layer="91"/>
<label x="129.54" y="314.96" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="BATT_CHG"/>
<wire x1="127" y1="91.44" x2="132.08" y2="91.44" width="0.1524" layer="91"/>
<label x="132.08" y="91.44" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="ANT" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="ANT"/>
<wire x1="124.46" y1="309.88" x2="132.08" y2="309.88" width="0.1524" layer="91"/>
<pinref part="L2" gate="G$1" pin="1"/>
</segment>
</net>
<net name="RF_A" class="0">
<segment>
<wire x1="142.24" y1="309.88" x2="147.32" y2="309.88" width="0.1524" layer="91"/>
<wire x1="147.32" y1="309.88" x2="152.4" y2="309.88" width="0.1524" layer="91"/>
<junction x="147.32" y="309.88"/>
<pinref part="L2" gate="G$1" pin="2"/>
<pinref part="C11" gate="G$1" pin="2"/>
<pinref part="L3" gate="G$1" pin="1"/>
</segment>
</net>
<net name="RF_B" class="0">
<segment>
<wire x1="162.56" y1="309.88" x2="167.64" y2="309.88" width="0.1524" layer="91"/>
<wire x1="167.64" y1="309.88" x2="172.72" y2="309.88" width="0.1524" layer="91"/>
<junction x="167.64" y="309.88"/>
<pinref part="L3" gate="G$1" pin="2"/>
<pinref part="C12" gate="G$1" pin="2"/>
<pinref part="L4" gate="G$1" pin="1"/>
</segment>
</net>
<net name="RF_50" class="0">
<segment>
<pinref part="C14" gate="G$1" pin="2"/>
<pinref part="R2" gate="G$1" pin="1"/>
<wire x1="182.88" y1="309.88" x2="187.96" y2="309.88" width="0.1524" layer="91"/>
<wire x1="187.96" y1="309.88" x2="198.12" y2="309.88" width="0.1524" layer="91"/>
<wire x1="198.12" y1="309.88" x2="203.2" y2="309.88" width="0.1524" layer="91"/>
<junction x="198.12" y="309.88"/>
<junction x="187.96" y="309.88"/>
<pinref part="L4" gate="G$1" pin="2"/>
<pinref part="C13" gate="G$1" pin="2"/>
</segment>
</net>
<net name="RF_ANT" class="0">
<segment>
<pinref part="R2" gate="G$1" pin="2"/>
<pinref part="C15" gate="G$1" pin="2"/>
<pinref part="AE1" gate="G$1" pin="FEED"/>
<wire x1="213.36" y1="309.88" x2="220.98" y2="309.88" width="0.1524" layer="91"/>
<wire x1="220.98" y1="309.88" x2="231.14" y2="309.88" width="0.1524" layer="91"/>
<junction x="220.98" y="309.88"/>
</segment>
</net>
<net name="VCOM" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VCOM"/>
<wire x1="411.48" y1="411.48" x2="419.1" y2="411.48" width="0.1524" layer="91"/>
<label x="411.48" y="411.48" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="C22" gate="G$1" pin="2"/>
<wire x1="269.24" y1="340.36" x2="269.24" y2="342.9" width="0.1524" layer="91"/>
<label x="269.24" y="342.9" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="VGL" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VGL"/>
<wire x1="411.48" y1="408.94" x2="419.1" y2="408.94" width="0.1524" layer="91"/>
<label x="411.48" y="408.94" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="D3" gate="G$1" pin="A"/>
<pinref part="C21" gate="G$1" pin="2"/>
<wire x1="340.36" y1="386.08" x2="345.44" y2="386.08" width="0.1524" layer="91"/>
<wire x1="345.44" y1="386.08" x2="350.52" y2="386.08" width="0.1524" layer="91"/>
<junction x="345.44" y="386.08"/>
<label x="350.52" y="386.08" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="VSL" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VSL"/>
<wire x1="411.48" y1="406.4" x2="419.1" y2="406.4" width="0.1524" layer="91"/>
<label x="411.48" y="406.4" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="C23" gate="G$1" pin="2"/>
<wire x1="284.48" y1="340.36" x2="284.48" y2="342.9" width="0.1524" layer="91"/>
<label x="284.48" y="342.9" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="VGH" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VGH"/>
<wire x1="411.48" y1="403.86" x2="419.1" y2="403.86" width="0.1524" layer="91"/>
<label x="411.48" y="403.86" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="D1" gate="G$1" pin="C"/>
<pinref part="C19" gate="G$1" pin="2"/>
<wire x1="340.36" y1="401.32" x2="363.22" y2="401.32" width="0.1524" layer="91"/>
<wire x1="363.22" y1="401.32" x2="370.84" y2="401.32" width="0.1524" layer="91"/>
<junction x="363.22" y="401.32"/>
<label x="370.84" y="401.32" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="VSH1" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VSH1"/>
<wire x1="411.48" y1="401.32" x2="419.1" y2="401.32" width="0.1524" layer="91"/>
<label x="411.48" y="401.32" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="C24" gate="G$1" pin="2"/>
<wire x1="299.72" y1="340.36" x2="299.72" y2="342.9" width="0.1524" layer="91"/>
<label x="299.72" y="342.9" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="VPP" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VPP"/>
<wire x1="411.48" y1="398.78" x2="419.1" y2="398.78" width="0.1524" layer="91"/>
<label x="411.48" y="398.78" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="C26" gate="G$1" pin="2"/>
<wire x1="330.2" y1="340.36" x2="330.2" y2="342.9" width="0.1524" layer="91"/>
<label x="330.2" y="342.9" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="EPD_VDD" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VDD"/>
<wire x1="411.48" y1="396.24" x2="419.1" y2="396.24" width="0.1524" layer="91"/>
<label x="411.48" y="396.24" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="C27" gate="G$1" pin="2"/>
<wire x1="345.44" y1="340.36" x2="345.44" y2="342.9" width="0.1524" layer="91"/>
<label x="345.44" y="342.9" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="VSH2" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="VSH2"/>
<wire x1="411.48" y1="363.22" x2="419.1" y2="363.22" width="0.1524" layer="91"/>
<label x="411.48" y="363.22" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="C25" gate="G$1" pin="2"/>
<wire x1="314.96" y1="340.36" x2="314.96" y2="342.9" width="0.1524" layer="91"/>
<label x="314.96" y="342.9" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="RESE" class="1">
<segment>
<pinref part="J2" gate="G$1" pin="RESE"/>
<wire x1="411.48" y1="358.14" x2="419.1" y2="358.14" width="0.1524" layer="91"/>
<label x="411.48" y="358.14" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="Q1" gate="G$1" pin="S"/>
<pinref part="R4" gate="G$1" pin="2"/>
<wire x1="304.8" y1="378.46" x2="304.8" y2="381" width="0.1524" layer="91"/>
<wire x1="304.8" y1="381" x2="304.8" y2="386.08" width="0.1524" layer="91"/>
<wire x1="304.8" y1="381" x2="309.88" y2="381" width="0.1524" layer="91"/>
<junction x="304.8" y="381"/>
<label x="309.88" y="381" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="GDR" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="GDR"/>
<wire x1="411.48" y1="355.6" x2="419.1" y2="355.6" width="0.1524" layer="91"/>
<label x="411.48" y="355.6" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="Q1" gate="G$1" pin="G"/>
<pinref part="R3" gate="G$1" pin="2"/>
<wire x1="287.02" y1="391.16" x2="292.1" y2="391.16" width="0.1524" layer="91"/>
<wire x1="292.1" y1="391.16" x2="297.18" y2="391.16" width="0.1524" layer="91"/>
<junction x="292.1" y="391.16"/>
<label x="287.02" y="391.16" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="EPD_SW" class="1">
<segment>
<pinref part="L5" gate="G$1" pin="2"/>
<pinref part="Q1" gate="G$1" pin="D"/>
<pinref part="D1" gate="G$1" pin="A"/>
<pinref part="C20" gate="G$1" pin="2"/>
<wire x1="287.02" y1="401.32" x2="304.8" y2="401.32" width="0.1524" layer="91"/>
<wire x1="304.8" y1="401.32" x2="322.58" y2="401.32" width="0.1524" layer="91"/>
<wire x1="322.58" y1="401.32" x2="330.2" y2="401.32" width="0.1524" layer="91"/>
<wire x1="304.8" y1="396.24" x2="304.8" y2="401.32" width="0.1524" layer="91"/>
<junction x="304.8" y="401.32"/>
<junction x="322.58" y="401.32"/>
</segment>
</net>
<net name="EPD_CP" class="0">
<segment>
<pinref part="C20" gate="G$1" pin="1"/>
<pinref part="D2" gate="G$1" pin="A"/>
<pinref part="D3" gate="G$1" pin="C"/>
<wire x1="322.58" y1="381" x2="322.58" y2="386.08" width="0.1524" layer="91"/>
<wire x1="322.58" y1="386.08" x2="322.58" y2="391.16" width="0.1524" layer="91"/>
<wire x1="322.58" y1="386.08" x2="330.2" y2="386.08" width="0.1524" layer="91"/>
<junction x="322.58" y="386.08"/>
</segment>
</net>
<net name="RTC_EVI" class="0">
<segment>
<pinref part="R5" gate="G$1" pin="2"/>
<wire x1="508" y1="396.24" x2="510.54" y2="396.24" width="0.1524" layer="91"/>
<pinref part="U2" gate="G$1" pin="EVI"/>
</segment>
</net>
<net name="RTC_INT_BK" class="0">
<segment>
<pinref part="R50" gate="G$1" pin="2"/>
<pinref part="Q18" gate="G$1" pin="G"/>
<wire x1="535.94" y1="393.7" x2="553.72" y2="393.7" width="0.1524" layer="91"/>
<wire x1="553.72" y1="393.7" x2="561.34" y2="393.7" width="0.1524" layer="91"/>
<junction x="553.72" y="393.7"/>
<pinref part="U2" gate="G$1" pin="INT"/>
</segment>
</net>
<net name="RTC_WAKE" class="0">
<segment>
<pinref part="Q18" gate="G$1" pin="D"/>
<pinref part="R51" gate="G$1" pin="2"/>
<pinref part="Q21" gate="G$1" pin="G"/>
<pinref part="C52" gate="G$1" pin="1"/>
<wire x1="568.96" y1="398.78" x2="574.04" y2="398.78" width="0.1524" layer="91"/>
<wire x1="574.04" y1="398.78" x2="581.66" y2="398.78" width="0.1524" layer="91"/>
<wire x1="581.66" y1="398.78" x2="589.28" y2="398.78" width="0.1524" layer="91"/>
<wire x1="574.04" y1="398.78" x2="574.04" y2="411.48" width="0.1524" layer="91"/>
<wire x1="574.04" y1="411.48" x2="576.58" y2="411.48" width="0.1524" layer="91"/>
<junction x="574.04" y="398.78"/>
<junction x="581.66" y="398.78"/>
</segment>
</net>
<net name="RTC_PULSE" class="0">
<segment>
<pinref part="C52" gate="G$1" pin="2"/>
<pinref part="R52" gate="G$1" pin="2"/>
<pinref part="Q19" gate="G$1" pin="G"/>
<wire x1="599.44" y1="398.78" x2="607.06" y2="398.78" width="0.1524" layer="91"/>
<wire x1="607.06" y1="398.78" x2="612.14" y2="398.78" width="0.1524" layer="91"/>
<junction x="607.06" y="398.78"/>
</segment>
</net>
<net name="RTC_QC_G" class="0">
<segment>
<pinref part="Q19" gate="G$1" pin="D"/>
<pinref part="R53" gate="G$1" pin="1"/>
<pinref part="Q20" gate="G$1" pin="G"/>
<wire x1="619.76" y1="403.86" x2="619.76" y2="408.94" width="0.1524" layer="91"/>
<wire x1="619.76" y1="408.94" x2="624.84" y2="408.94" width="0.1524" layer="91"/>
<wire x1="624.84" y1="408.94" x2="627.38" y2="408.94" width="0.1524" layer="91"/>
<junction x="624.84" y="408.94"/>
</segment>
</net>
<net name="VBAT" class="1">
<segment>
<pinref part="R53" gate="G$1" pin="2"/>
<pinref part="Q20" gate="G$1" pin="S"/>
<pinref part="SUP55" gate="G$1" pin="VBAT"/>
<wire x1="624.84" y1="419.1" x2="629.92" y2="419.1" width="0.1524" layer="91"/>
<wire x1="629.92" y1="419.1" x2="635" y2="419.1" width="0.1524" layer="91"/>
<wire x1="635" y1="414.02" x2="635" y2="419.1" width="0.1524" layer="91"/>
<wire x1="629.92" y1="419.1" x2="629.92" y2="421.64" width="0.1524" layer="91"/>
<junction x="629.92" y="419.1"/>
</segment>
<segment>
<pinref part="SUP95" gate="G$1" pin="VBAT"/>
<pinref part="SW_BTN0" gate="G$1" pin="1"/>
<pinref part="SW_BTN1" gate="G$1" pin="1"/>
<pinref part="SW_BTN2" gate="G$1" pin="1"/>
<wire x1="441.96" y1="193.04" x2="441.96" y2="226.06" width="0.1524" layer="91"/>
<wire x1="441.96" y1="226.06" x2="441.96" y2="259.08" width="0.1524" layer="91"/>
<wire x1="441.96" y1="259.08" x2="441.96" y2="261.62" width="0.1524" layer="91"/>
<wire x1="441.96" y1="259.08" x2="449.58" y2="259.08" width="0.1524" layer="91"/>
<wire x1="441.96" y1="226.06" x2="449.58" y2="226.06" width="0.1524" layer="91"/>
<wire x1="441.96" y1="193.04" x2="449.58" y2="193.04" width="0.1524" layer="91"/>
<junction x="441.96" y="259.08"/>
<junction x="441.96" y="226.06"/>
</segment>
<segment>
<pinref part="Q6" gate="G$1" pin="S"/>
<pinref part="SUP103" gate="G$1" pin="VBAT"/>
<pinref part="R26" gate="G$1" pin="2"/>
<wire x1="589.28" y1="248.92" x2="589.28" y2="254" width="0.1524" layer="91"/>
<wire x1="574.04" y1="254" x2="581.66" y2="254" width="0.1524" layer="91"/>
<wire x1="581.66" y1="254" x2="589.28" y2="254" width="0.1524" layer="91"/>
<wire x1="581.66" y1="254" x2="581.66" y2="256.54" width="0.1524" layer="91"/>
<junction x="581.66" y="254"/>
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="BATT"/>
<wire x1="127" y1="111.76" x2="132.08" y2="111.76" width="0.1524" layer="91"/>
<label x="132.08" y="111.76" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="BATT+" gate="G$1" pin="1"/>
<pinref part="C42" gate="G$1" pin="2"/>
<wire x1="20.32" y1="40.64" x2="33.02" y2="40.64" width="0.1524" layer="91"/>
<wire x1="33.02" y1="40.64" x2="45.72" y2="40.64" width="0.1524" layer="91"/>
<junction x="33.02" y="40.64"/>
<label x="45.72" y="40.64" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q8" gate="G$1" pin="D"/>
<pinref part="SUP121" gate="G$1" pin="VBAT"/>
<wire x1="238.76" y1="106.68" x2="248.92" y2="106.68" width="0.1524" layer="91"/>
<wire x1="238.76" y1="106.68" x2="238.76" y2="109.22" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U8" gate="G$1" pin="VDD"/>
<pinref part="U8" gate="G$1" pin="EN/ONE_SHOT"/>
<pinref part="C47" gate="G$1" pin="2"/>
<pinref part="SUP130" gate="G$1" pin="VBAT"/>
<wire x1="441.96" y1="111.76" x2="447.04" y2="111.76" width="0.1524" layer="91"/>
<wire x1="441.96" y1="109.22" x2="441.96" y2="111.76" width="0.1524" layer="91"/>
<wire x1="441.96" y1="109.22" x2="447.04" y2="109.22" width="0.1524" layer="91"/>
<wire x1="406.4" y1="111.76" x2="416.56" y2="111.76" width="0.1524" layer="91"/>
<wire x1="416.56" y1="111.76" x2="441.96" y2="111.76" width="0.1524" layer="91"/>
<wire x1="406.4" y1="111.76" x2="406.4" y2="114.3" width="0.1524" layer="91"/>
<junction x="441.96" y="111.76"/>
<junction x="416.56" y="111.76"/>
</segment>
<segment>
<pinref part="R44" gate="G$1" pin="2"/>
<pinref part="Q11" gate="G$1" pin="S"/>
<pinref part="SUP137" gate="G$1" pin="VBAT"/>
<wire x1="497.84" y1="50.8" x2="505.46" y2="50.8" width="0.1524" layer="91"/>
<wire x1="505.46" y1="50.8" x2="513.08" y2="50.8" width="0.1524" layer="91"/>
<wire x1="513.08" y1="45.72" x2="513.08" y2="50.8" width="0.1524" layer="91"/>
<wire x1="505.46" y1="50.8" x2="505.46" y2="53.34" width="0.1524" layer="91"/>
<junction x="505.46" y="50.8"/>
</segment>
<segment>
<pinref part="TP2" gate="G$1" pin="1"/>
<wire x1="574.04" y1="116.84" x2="579.12" y2="116.84" width="0.1524" layer="91"/>
<label x="579.12" y="116.84" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R56" gate="G$1" pin="1"/>
<wire x1="462.28" y1="401.32" x2="462.28" y2="403.86" width="0.1524" layer="91"/>
<label x="462.28" y="403.86" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="RTC_WAKE_OUT" class="0">
<segment>
<pinref part="Q20" gate="G$1" pin="D"/>
<pinref part="D14" gate="G$1" pin="A"/>
<wire x1="635" y1="401.32" x2="635" y2="403.86" width="0.1524" layer="91"/>
</segment>
</net>
<net name="M_DRV" class="0">
<segment>
<pinref part="D14" gate="G$1" pin="C"/>
<wire x1="635" y1="388.62" x2="635" y2="391.16" width="0.1524" layer="91"/>
<label x="635" y="388.62" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="D4" gate="G$1" pin="C"/>
<wire x1="467.36" y1="246.38" x2="467.36" y2="248.92" width="0.1524" layer="91"/>
<label x="467.36" y="246.38" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="D5" gate="G$1" pin="C"/>
<wire x1="467.36" y1="213.36" x2="467.36" y2="215.9" width="0.1524" layer="91"/>
<label x="467.36" y="213.36" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="D6" gate="G$1" pin="C"/>
<wire x1="467.36" y1="180.34" x2="467.36" y2="182.88" width="0.1524" layer="91"/>
<label x="467.36" y="180.34" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="U8" gate="G$1" pin="DELAY/M_DRV"/>
<pinref part="R36" gate="G$1" pin="2"/>
<wire x1="434.34" y1="104.14" x2="436.88" y2="104.14" width="0.1524" layer="91"/>
<wire x1="436.88" y1="104.14" x2="447.04" y2="104.14" width="0.1524" layer="91"/>
<junction x="436.88" y="104.14"/>
<label x="434.34" y="104.14" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="VBUS_C" class="1">
<segment>
<pinref part="J1" gate="G$1" pin="VBUS"/>
<pinref part="F1" gate="G$1" pin="1"/>
<wire x1="38.1" y1="259.08" x2="50.8" y2="259.08" width="0.1524" layer="91"/>
</segment>
</net>
<net name="VBUS" class="1">
<segment>
<pinref part="F1" gate="G$1" pin="2"/>
<pinref part="SUP62" gate="G$1" pin="VBUS"/>
<wire x1="60.96" y1="259.08" x2="76.2" y2="259.08" width="0.1524" layer="91"/>
<wire x1="76.2" y1="259.08" x2="76.2" y2="261.62" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="VBUS"/>
<pinref part="SUP66" gate="G$1" pin="VBUS"/>
<wire x1="96.52" y1="187.96" x2="101.6" y2="187.96" width="0.1524" layer="91"/>
<wire x1="101.6" y1="187.96" x2="101.6" y2="190.5" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="VREGIN"/>
<pinref part="SUP68" gate="G$1" pin="VBUS"/>
<wire x1="182.88" y1="259.08" x2="190.5" y2="259.08" width="0.1524" layer="91"/>
<wire x1="182.88" y1="259.08" x2="182.88" y2="261.62" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="C33" gate="G$1" pin="2"/>
<pinref part="C34" gate="G$1" pin="2"/>
<pinref part="SUP78" gate="G$1" pin="VBUS"/>
<wire x1="142.24" y1="198.12" x2="152.4" y2="198.12" width="0.1524" layer="91"/>
<wire x1="142.24" y1="198.12" x2="142.24" y2="200.66" width="0.1524" layer="91"/>
<junction x="142.24" y="198.12"/>
</segment>
<segment>
<pinref part="R15" gate="G$1" pin="2"/>
<pinref part="SUP83" gate="G$1" pin="VBUS"/>
<wire x1="223.52" y1="198.12" x2="223.52" y2="200.66" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="D7" gate="G$1" pin="A"/>
<pinref part="SUP108" gate="G$1" pin="VBUS"/>
<wire x1="25.4" y1="116.84" x2="30.48" y2="116.84" width="0.1524" layer="91"/>
<wire x1="25.4" y1="116.84" x2="25.4" y2="119.38" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="D9" gate="G$1" pin="A"/>
<pinref part="SUP120" gate="G$1" pin="VBUS"/>
<pinref part="Q8" gate="G$1" pin="G"/>
<wire x1="233.68" y1="121.92" x2="238.76" y2="121.92" width="0.1524" layer="91"/>
<wire x1="233.68" y1="121.92" x2="233.68" y2="124.46" width="0.1524" layer="91"/>
<wire x1="254" y1="114.3" x2="254" y2="116.84" width="0.1524" layer="91"/>
<wire x1="233.68" y1="116.84" x2="254" y2="116.84" width="0.1524" layer="91"/>
<wire x1="233.68" y1="116.84" x2="233.68" y2="121.92" width="0.1524" layer="91"/>
<junction x="233.68" y="121.92"/>
</segment>
<segment>
<pinref part="R40" gate="G$1" pin="2"/>
<pinref part="SUP138" gate="G$1" pin="VBUS"/>
<wire x1="421.64" y1="71.12" x2="421.64" y2="73.66" width="0.1524" layer="91"/>
</segment>
</net>
<net name="CC1" class="0">
<segment>
<pinref part="J1" gate="G$1" pin="CC1"/>
<wire x1="38.1" y1="254" x2="43.18" y2="254" width="0.1524" layer="91"/>
<label x="43.18" y="254" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R9" gate="G$1" pin="2"/>
<wire x1="71.12" y1="223.52" x2="71.12" y2="226.06" width="0.1524" layer="91"/>
<label x="71.12" y="226.06" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="CC2" class="0">
<segment>
<pinref part="J1" gate="G$1" pin="CC2"/>
<wire x1="38.1" y1="251.46" x2="43.18" y2="251.46" width="0.1524" layer="91"/>
<label x="43.18" y="251.46" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R10" gate="G$1" pin="2"/>
<wire x1="86.36" y1="223.52" x2="86.36" y2="226.06" width="0.1524" layer="91"/>
<label x="86.36" y="226.06" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="USB_DP" class="0">
<segment>
<pinref part="J1" gate="G$1" pin="D+"/>
<wire x1="38.1" y1="246.38" x2="43.18" y2="246.38" width="0.1524" layer="91"/>
<label x="43.18" y="246.38" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="IO1"/>
<wire x1="71.12" y1="187.96" x2="76.2" y2="187.96" width="0.1524" layer="91"/>
<label x="71.12" y="187.96" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="D+"/>
<wire x1="185.42" y1="238.76" x2="190.5" y2="238.76" width="0.1524" layer="91"/>
<label x="185.42" y="238.76" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="USB_DN" class="0">
<segment>
<pinref part="J1" gate="G$1" pin="D-"/>
<wire x1="38.1" y1="243.84" x2="43.18" y2="243.84" width="0.1524" layer="91"/>
<label x="43.18" y="243.84" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="IO2"/>
<wire x1="71.12" y1="185.42" x2="76.2" y2="185.42" width="0.1524" layer="91"/>
<label x="71.12" y="185.42" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="D-"/>
<wire x1="185.42" y1="236.22" x2="190.5" y2="236.22" width="0.1524" layer="91"/>
<label x="185.42" y="236.22" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="CP_VBUS" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="VBUS"/>
<wire x1="185.42" y1="256.54" x2="190.5" y2="256.54" width="0.1524" layer="91"/>
<label x="185.42" y="256.54" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="R15" gate="G$1" pin="1"/>
<pinref part="R16" gate="G$1" pin="2"/>
<wire x1="223.52" y1="182.88" x2="223.52" y2="185.42" width="0.1524" layer="91"/>
<wire x1="223.52" y1="185.42" x2="223.52" y2="187.96" width="0.1524" layer="91"/>
<wire x1="223.52" y1="185.42" x2="228.6" y2="185.42" width="0.1524" layer="91"/>
<junction x="223.52" y="185.42"/>
<label x="228.6" y="185.42" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="USB_3V3" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="VDD"/>
<pinref part="U5" gate="G$1" pin="VIO"/>
<wire x1="185.42" y1="251.46" x2="190.5" y2="251.46" width="0.1524" layer="91"/>
<wire x1="185.42" y1="248.92" x2="185.42" y2="251.46" width="0.1524" layer="91"/>
<wire x1="185.42" y1="248.92" x2="190.5" y2="248.92" width="0.1524" layer="91"/>
<label x="185.42" y="251.46" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="R11" gate="G$1" pin="1"/>
<wire x1="170.18" y1="243.84" x2="172.72" y2="243.84" width="0.1524" layer="91"/>
<label x="170.18" y="243.84" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="U9" gate="G$1" pin="VCCA"/>
<pinref part="U9" gate="G$1" pin="DIR"/>
<wire x1="241.3" y1="274.32" x2="246.38" y2="274.32" width="0.1524" layer="91"/>
<wire x1="241.3" y1="269.24" x2="241.3" y2="274.32" width="0.1524" layer="91"/>
<wire x1="241.3" y1="269.24" x2="246.38" y2="269.24" width="0.1524" layer="91"/>
<label x="241.3" y="274.32" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="R14" gate="G$1" pin="1"/>
<wire x1="233.68" y1="226.06" x2="233.68" y2="228.6" width="0.1524" layer="91"/>
<label x="233.68" y="226.06" size="1.27" layer="95" rot="R270" xref="yes"/>
</segment>
<segment>
<pinref part="U10" gate="G$1" pin="VCCA"/>
<wire x1="241.3" y1="248.92" x2="246.38" y2="248.92" width="0.1524" layer="91"/>
<label x="241.3" y="248.92" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="C35" gate="G$1" pin="2"/>
<pinref part="C36" gate="G$1" pin="2"/>
<pinref part="C48" gate="G$1" pin="2"/>
<pinref part="C49" gate="G$1" pin="2"/>
<wire x1="167.64" y1="198.12" x2="177.8" y2="198.12" width="0.1524" layer="91"/>
<wire x1="177.8" y1="198.12" x2="187.96" y2="198.12" width="0.1524" layer="91"/>
<wire x1="187.96" y1="198.12" x2="198.12" y2="198.12" width="0.1524" layer="91"/>
<wire x1="198.12" y1="198.12" x2="203.2" y2="198.12" width="0.1524" layer="91"/>
<junction x="198.12" y="198.12"/>
<junction x="177.8" y="198.12"/>
<junction x="187.96" y="198.12"/>
<label x="203.2" y="198.12" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="CP_RST" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="RSTB"/>
<pinref part="R11" gate="G$1" pin="2"/>
<wire x1="182.88" y1="243.84" x2="190.5" y2="243.84" width="0.1524" layer="91"/>
</segment>
</net>
<net name="CP_TXD" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="TXD"/>
<pinref part="U9" gate="G$1" pin="A"/>
<wire x1="215.9" y1="259.08" x2="226.06" y2="259.08" width="0.1524" layer="91"/>
<wire x1="226.06" y1="259.08" x2="226.06" y2="264.16" width="0.1524" layer="91"/>
<wire x1="226.06" y1="264.16" x2="246.38" y2="264.16" width="0.1524" layer="91"/>
</segment>
</net>
<net name="UART_RX_BUF" class="0">
<segment>
<pinref part="U9" gate="G$1" pin="B"/>
<pinref part="R13" gate="G$1" pin="1"/>
<pinref part="R54" gate="G$1" pin="1"/>
<wire x1="271.78" y1="264.16" x2="279.4" y2="264.16" width="0.1524" layer="91"/>
<wire x1="279.4" y1="264.16" x2="284.48" y2="264.16" width="0.1524" layer="91"/>
<junction x="279.4" y="264.16"/>
</segment>
</net>
<net name="CP_RXD" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="RXD"/>
<pinref part="U10" gate="G$1" pin="A"/>
<pinref part="R14" gate="G$1" pin="2"/>
<wire x1="215.9" y1="254" x2="226.06" y2="254" width="0.1524" layer="91"/>
<wire x1="226.06" y1="238.76" x2="226.06" y2="254" width="0.1524" layer="91"/>
<wire x1="226.06" y1="238.76" x2="233.68" y2="238.76" width="0.1524" layer="91"/>
<wire x1="233.68" y1="238.76" x2="246.38" y2="238.76" width="0.1524" layer="91"/>
<junction x="233.68" y="238.76"/>
</segment>
</net>
<net name="RTS" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="RTS"/>
<wire x1="215.9" y1="248.92" x2="218.44" y2="248.92" width="0.1524" layer="91"/>
<label x="218.44" y="248.92" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q4" gate="G$1" pin="E"/>
<wire x1="274.32" y1="215.9" x2="274.32" y2="218.44" width="0.1524" layer="91"/>
<wire x1="274.32" y1="215.9" x2="279.4" y2="215.9" width="0.1524" layer="91"/>
<label x="279.4" y="215.9" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R18" gate="G$1" pin="1"/>
<wire x1="248.92" y1="187.96" x2="254" y2="187.96" width="0.1524" layer="91"/>
<label x="248.92" y="187.96" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="DTR" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="DTR"/>
<wire x1="215.9" y1="246.38" x2="218.44" y2="246.38" width="0.1524" layer="91"/>
<label x="218.44" y="246.38" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R17" gate="G$1" pin="1"/>
<wire x1="248.92" y1="223.52" x2="254" y2="223.52" width="0.1524" layer="91"/>
<label x="248.92" y="223.52" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="Q5" gate="G$1" pin="E"/>
<wire x1="274.32" y1="180.34" x2="274.32" y2="182.88" width="0.1524" layer="91"/>
<wire x1="274.32" y1="180.34" x2="279.4" y2="180.34" width="0.1524" layer="91"/>
<label x="279.4" y="180.34" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="Q_RST_B" class="0">
<segment>
<pinref part="Q4" gate="G$1" pin="B"/>
<pinref part="R17" gate="G$1" pin="2"/>
<wire x1="264.16" y1="223.52" x2="266.7" y2="223.52" width="0.1524" layer="91"/>
</segment>
</net>
<net name="Q_RST_C" class="0">
<segment>
<pinref part="Q4" gate="G$1" pin="C"/>
<pinref part="D11" gate="G$1" pin="C"/>
<wire x1="274.32" y1="228.6" x2="274.32" y2="231.14" width="0.1524" layer="91"/>
<wire x1="274.32" y1="231.14" x2="279.4" y2="231.14" width="0.1524" layer="91"/>
</segment>
</net>
<net name="Q_BOOT_B" class="0">
<segment>
<pinref part="Q5" gate="G$1" pin="B"/>
<pinref part="R18" gate="G$1" pin="2"/>
<wire x1="264.16" y1="187.96" x2="266.7" y2="187.96" width="0.1524" layer="91"/>
</segment>
</net>
<net name="Q_BOOT_C" class="0">
<segment>
<pinref part="Q5" gate="G$1" pin="C"/>
<pinref part="D12" gate="G$1" pin="C"/>
<wire x1="274.32" y1="193.04" x2="274.32" y2="195.58" width="0.1524" layer="91"/>
<wire x1="274.32" y1="195.58" x2="279.4" y2="195.58" width="0.1524" layer="91"/>
</segment>
</net>
<net name="BTN0_SW" class="0">
<segment>
<pinref part="SW_BTN0" gate="G$1" pin="2"/>
<pinref part="R21" gate="G$1" pin="2"/>
<pinref part="D4" gate="G$1" pin="A"/>
<pinref part="Q12" gate="G$1" pin="G"/>
<wire x1="459.74" y1="259.08" x2="467.36" y2="259.08" width="0.1524" layer="91"/>
<wire x1="467.36" y1="259.08" x2="480.06" y2="259.08" width="0.1524" layer="91"/>
<wire x1="480.06" y1="259.08" x2="490.22" y2="259.08" width="0.1524" layer="91"/>
<junction x="480.06" y="259.08"/>
<junction x="467.36" y="259.08"/>
</segment>
</net>
<net name="BTN1_SW" class="0">
<segment>
<pinref part="SW_BTN1" gate="G$1" pin="2"/>
<pinref part="R23" gate="G$1" pin="2"/>
<pinref part="D5" gate="G$1" pin="A"/>
<pinref part="Q13" gate="G$1" pin="G"/>
<wire x1="459.74" y1="226.06" x2="467.36" y2="226.06" width="0.1524" layer="91"/>
<wire x1="467.36" y1="226.06" x2="480.06" y2="226.06" width="0.1524" layer="91"/>
<wire x1="480.06" y1="226.06" x2="490.22" y2="226.06" width="0.1524" layer="91"/>
<junction x="480.06" y="226.06"/>
<junction x="467.36" y="226.06"/>
</segment>
</net>
<net name="BTN2_SW" class="0">
<segment>
<pinref part="SW_BTN2" gate="G$1" pin="2"/>
<pinref part="R25" gate="G$1" pin="2"/>
<pinref part="D6" gate="G$1" pin="A"/>
<pinref part="Q14" gate="G$1" pin="G"/>
<wire x1="459.74" y1="193.04" x2="467.36" y2="193.04" width="0.1524" layer="91"/>
<wire x1="467.36" y1="193.04" x2="480.06" y2="193.04" width="0.1524" layer="91"/>
<wire x1="480.06" y1="193.04" x2="490.22" y2="193.04" width="0.1524" layer="91"/>
<junction x="467.36" y="193.04"/>
<junction x="480.06" y="193.04"/>
</segment>
</net>
<net name="BAT_SW" class="0">
<segment>
<pinref part="Q6" gate="G$1" pin="D"/>
<pinref part="R28" gate="G$1" pin="2"/>
<wire x1="589.28" y1="236.22" x2="589.28" y2="238.76" width="0.1524" layer="91"/>
</segment>
</net>
<net name="BAT_G" class="0">
<segment>
<pinref part="Q6" gate="G$1" pin="G"/>
<pinref part="R26" gate="G$1" pin="1"/>
<pinref part="Q7" gate="G$1" pin="D"/>
<wire x1="574.04" y1="243.84" x2="581.66" y2="243.84" width="0.1524" layer="91"/>
<wire x1="574.04" y1="233.68" x2="574.04" y2="243.84" width="0.1524" layer="91"/>
<junction x="574.04" y="243.84"/>
</segment>
</net>
<net name="HARV_IN" class="1">
<segment>
<pinref part="U6" gate="G$1" pin="IN_HV"/>
<pinref part="D7" gate="G$1" pin="C"/>
<pinref part="D8" gate="G$1" pin="C"/>
<pinref part="C39" gate="G$1" pin="2"/>
<pinref part="R30" gate="G$1" pin="2"/>
<wire x1="40.64" y1="116.84" x2="50.8" y2="116.84" width="0.1524" layer="91"/>
<wire x1="50.8" y1="116.84" x2="60.96" y2="116.84" width="0.1524" layer="91"/>
<wire x1="60.96" y1="116.84" x2="76.2" y2="116.84" width="0.1524" layer="91"/>
<wire x1="76.2" y1="116.84" x2="96.52" y2="116.84" width="0.1524" layer="91"/>
<wire x1="40.64" y1="132.08" x2="50.8" y2="132.08" width="0.1524" layer="91"/>
<wire x1="50.8" y1="116.84" x2="50.8" y2="132.08" width="0.1524" layer="91"/>
<junction x="50.8" y="116.84"/>
<junction x="60.96" y="116.84"/>
<junction x="76.2" y="116.84"/>
</segment>
</net>
<net name="SOL_SW" class="1">
<segment>
<pinref part="D8" gate="G$1" pin="A"/>
<wire x1="25.4" y1="132.08" x2="30.48" y2="132.08" width="0.1524" layer="91"/>
<label x="25.4" y="132.08" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="Q15" gate="G$1" pin="D"/>
<wire x1="152.4" y1="35.56" x2="162.56" y2="35.56" width="0.1524" layer="91"/>
<label x="162.56" y="35.56" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="SPV_LHV" class="1">
<segment>
<pinref part="U6" gate="G$1" pin="L_HV"/>
<pinref part="L6" gate="G$1" pin="2"/>
<wire x1="88.9" y1="111.76" x2="96.52" y2="111.76" width="0.1524" layer="91"/>
</segment>
</net>
<net name="SPV_LLV" class="1">
<segment>
<pinref part="U6" gate="G$1" pin="IN_LV"/>
<pinref part="L6" gate="G$1" pin="1"/>
<wire x1="88.9" y1="101.6" x2="96.52" y2="101.6" width="0.1524" layer="91"/>
</segment>
</net>
<net name="MPP" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="MPP"/>
<pinref part="R30" gate="G$1" pin="1"/>
<pinref part="R31" gate="G$1" pin="2"/>
<wire x1="60.96" y1="96.52" x2="60.96" y2="106.68" width="0.1524" layer="91"/>
<wire x1="60.96" y1="96.52" x2="96.52" y2="96.52" width="0.1524" layer="91"/>
<wire x1="60.96" y1="93.98" x2="60.96" y2="96.52" width="0.1524" layer="91"/>
<junction x="60.96" y="96.52"/>
</segment>
</net>
<net name="MPP_SET" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="MPP_SET"/>
<pinref part="R31" gate="G$1" pin="1"/>
<pinref part="R32" gate="G$1" pin="2"/>
<wire x1="68.58" y1="93.98" x2="96.52" y2="93.98" width="0.1524" layer="91"/>
<wire x1="68.58" y1="81.28" x2="68.58" y2="93.98" width="0.1524" layer="91"/>
<wire x1="60.96" y1="81.28" x2="68.58" y2="81.28" width="0.1524" layer="91"/>
<wire x1="60.96" y1="78.74" x2="60.96" y2="81.28" width="0.1524" layer="91"/>
<wire x1="60.96" y1="81.28" x2="60.96" y2="83.82" width="0.1524" layer="91"/>
<junction x="60.96" y="81.28"/>
</segment>
</net>
<net name="MPP_REF" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="MPP_REF"/>
<pinref part="C40" gate="G$1" pin="2"/>
<wire x1="78.74" y1="91.44" x2="96.52" y2="91.44" width="0.1524" layer="91"/>
</segment>
</net>
<net name="VSTORE" class="1">
<segment>
<pinref part="U6" gate="G$1" pin="STORE"/>
<pinref part="R33" gate="G$1" pin="2"/>
<pinref part="C41" gate="G$1" pin="2"/>
<wire x1="127" y1="116.84" x2="167.64" y2="116.84" width="0.1524" layer="91"/>
<wire x1="167.64" y1="116.84" x2="182.88" y2="116.84" width="0.1524" layer="91"/>
<wire x1="182.88" y1="116.84" x2="193.04" y2="116.84" width="0.1524" layer="91"/>
<junction x="167.64" y="116.84"/>
<junction x="182.88" y="116.84"/>
<label x="193.04" y="116.84" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="TP4" gate="G$1" pin="1"/>
<wire x1="574.04" y1="101.6" x2="579.12" y2="101.6" width="0.1524" layer="91"/>
<label x="579.12" y="101.6" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="UVP" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="UVP"/>
<pinref part="R33" gate="G$1" pin="1"/>
<pinref part="R34" gate="G$1" pin="2"/>
<wire x1="127" y1="106.68" x2="167.64" y2="106.68" width="0.1524" layer="91"/>
<wire x1="167.64" y1="104.14" x2="167.64" y2="106.68" width="0.1524" layer="91"/>
<junction x="167.64" y="106.68"/>
</segment>
</net>
<net name="EOC" class="0">
<segment>
<pinref part="U6" gate="G$1" pin="EOC"/>
<pinref part="R34" gate="G$1" pin="1"/>
<pinref part="R35" gate="G$1" pin="2"/>
<wire x1="127" y1="104.14" x2="157.48" y2="104.14" width="0.1524" layer="91"/>
<wire x1="157.48" y1="93.98" x2="157.48" y2="104.14" width="0.1524" layer="91"/>
<wire x1="157.48" y1="93.98" x2="167.64" y2="93.98" width="0.1524" layer="91"/>
<wire x1="167.64" y1="91.44" x2="167.64" y2="93.98" width="0.1524" layer="91"/>
<junction x="167.64" y="93.98"/>
</segment>
</net>
<net name="VSOLAR" class="1">
<segment>
<pinref part="SOLAR+" gate="G$1" pin="1"/>
<wire x1="76.2" y1="40.64" x2="81.28" y2="40.64" width="0.1524" layer="91"/>
<label x="81.28" y="40.64" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R45" gate="G$1" pin="2"/>
<pinref part="R46" gate="G$1" pin="2"/>
<pinref part="Q15" gate="G$1" pin="S"/>
<wire x1="106.68" y1="35.56" x2="116.84" y2="35.56" width="0.1524" layer="91"/>
<wire x1="116.84" y1="35.56" x2="127" y2="35.56" width="0.1524" layer="91"/>
<wire x1="127" y1="35.56" x2="142.24" y2="35.56" width="0.1524" layer="91"/>
<junction x="116.84" y="35.56"/>
<junction x="127" y="35.56"/>
<label x="106.68" y="35.56" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
</net>
<net name="SOL_ON" class="0">
<segment>
<pinref part="R45" gate="G$1" pin="1"/>
<pinref part="Q16" gate="G$1" pin="G"/>
<pinref part="Q17" gate="G$1" pin="D"/>
<wire x1="116.84" y1="15.24" x2="116.84" y2="20.32" width="0.1524" layer="91"/>
<wire x1="116.84" y1="20.32" x2="116.84" y2="25.4" width="0.1524" layer="91"/>
<wire x1="116.84" y1="15.24" x2="139.7" y2="15.24" width="0.1524" layer="91"/>
<wire x1="106.68" y1="20.32" x2="116.84" y2="20.32" width="0.1524" layer="91"/>
<junction x="116.84" y="20.32"/>
</segment>
</net>
<net name="SOL_G" class="0">
<segment>
<pinref part="R46" gate="G$1" pin="1"/>
<pinref part="Q15" gate="G$1" pin="G"/>
<pinref part="Q16" gate="G$1" pin="D"/>
<wire x1="127" y1="25.4" x2="147.32" y2="25.4" width="0.1524" layer="91"/>
<wire x1="147.32" y1="25.4" x2="147.32" y2="27.94" width="0.1524" layer="91"/>
<wire x1="147.32" y1="20.32" x2="147.32" y2="25.4" width="0.1524" layer="91"/>
<junction x="147.32" y="25.4"/>
</segment>
</net>
<net name="USB_EN" class="0">
<segment>
<pinref part="Q17" gate="G$1" pin="G"/>
<wire x1="96.52" y1="15.24" x2="99.06" y2="15.24" width="0.1524" layer="91"/>
<label x="96.52" y="15.24" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="D10" gate="G$1" pin="A2"/>
<wire x1="502.92" y1="106.68" x2="508" y2="106.68" width="0.1524" layer="91"/>
<label x="502.92" y="106.68" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="R40" gate="G$1" pin="1"/>
<pinref part="R41" gate="G$1" pin="2"/>
<pinref part="Q9" gate="G$1" pin="G"/>
<wire x1="421.64" y1="55.88" x2="421.64" y2="58.42" width="0.1524" layer="91"/>
<wire x1="421.64" y1="58.42" x2="421.64" y2="60.96" width="0.1524" layer="91"/>
<wire x1="421.64" y1="58.42" x2="431.8" y2="58.42" width="0.1524" layer="91"/>
<wire x1="431.8" y1="58.42" x2="444.5" y2="58.42" width="0.1524" layer="91"/>
<wire x1="431.8" y1="58.42" x2="431.8" y2="63.5" width="0.1524" layer="91"/>
<junction x="421.64" y="58.42"/>
<junction x="431.8" y="58.42"/>
<label x="431.8" y="63.5" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="VSYS" class="1">
<segment>
<pinref part="D9" gate="G$1" pin="C"/>
<pinref part="Q8" gate="G$1" pin="S"/>
<pinref part="C43" gate="G$1" pin="2"/>
<pinref part="C44" gate="G$1" pin="2"/>
<pinref part="U7" gate="G$1" pin="VIN"/>
<wire x1="248.92" y1="121.92" x2="274.32" y2="121.92" width="0.1524" layer="91"/>
<wire x1="274.32" y1="106.68" x2="274.32" y2="121.92" width="0.1524" layer="91"/>
<wire x1="274.32" y1="121.92" x2="279.4" y2="121.92" width="0.1524" layer="91"/>
<wire x1="259.08" y1="106.68" x2="274.32" y2="106.68" width="0.1524" layer="91"/>
<wire x1="274.32" y1="106.68" x2="284.48" y2="106.68" width="0.1524" layer="91"/>
<wire x1="284.48" y1="106.68" x2="294.64" y2="106.68" width="0.1524" layer="91"/>
<wire x1="294.64" y1="106.68" x2="320.04" y2="106.68" width="0.1524" layer="91"/>
<junction x="294.64" y="106.68"/>
<junction x="274.32" y="121.92"/>
<junction x="284.48" y="106.68"/>
<junction x="274.32" y="106.68"/>
<label x="279.4" y="121.92" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="TP3" gate="G$1" pin="1"/>
<wire x1="574.04" y1="109.22" x2="579.12" y2="109.22" width="0.1524" layer="91"/>
<label x="579.12" y="109.22" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="DC_EN" class="0">
<segment>
<pinref part="U7" gate="G$1" pin="EN"/>
<wire x1="314.96" y1="104.14" x2="320.04" y2="104.14" width="0.1524" layer="91"/>
<label x="314.96" y="104.14" size="1.27" layer="95" rot="R180" xref="yes"/>
</segment>
<segment>
<pinref part="D10" gate="G$1" pin="K"/>
<pinref part="R37" gate="G$1" pin="2"/>
<wire x1="523.24" y1="109.22" x2="530.86" y2="109.22" width="0.1524" layer="91"/>
<wire x1="530.86" y1="109.22" x2="538.48" y2="109.22" width="0.1524" layer="91"/>
<junction x="530.86" y="109.22"/>
<label x="538.48" y="109.22" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="TP5" gate="G$1" pin="1"/>
<wire x1="574.04" y1="93.98" x2="579.12" y2="93.98" width="0.1524" layer="91"/>
<label x="579.12" y="93.98" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="RT_SW1" class="1">
<segment>
<pinref part="U7" gate="G$1" pin="SW1"/>
<pinref part="L7" gate="G$1" pin="2"/>
<wire x1="340.36" y1="106.68" x2="350.52" y2="106.68" width="0.1524" layer="91"/>
</segment>
</net>
<net name="RT_SW2" class="1">
<segment>
<pinref part="U7" gate="G$1" pin="SW2"/>
<pinref part="L7" gate="G$1" pin="1"/>
<wire x1="340.36" y1="96.52" x2="350.52" y2="96.52" width="0.1524" layer="91"/>
</segment>
</net>
<net name="TPL_DRV" class="0">
<segment>
<pinref part="U8" gate="G$1" pin="DRVN"/>
<pinref part="D10" gate="G$1" pin="A1"/>
<wire x1="477.52" y1="111.76" x2="508" y2="111.76" width="0.1524" layer="91"/>
</segment>
</net>
<net name="TPL_DONE_R" class="0">
<segment>
<pinref part="U8" gate="G$1" pin="DONE"/>
<pinref part="R38" gate="G$1" pin="2"/>
<wire x1="477.52" y1="104.14" x2="482.6" y2="104.14" width="0.1524" layer="91"/>
<wire x1="482.6" y1="91.44" x2="482.6" y2="104.14" width="0.1524" layer="91"/>
<wire x1="482.6" y1="91.44" x2="487.68" y2="91.44" width="0.1524" layer="91"/>
<wire x1="487.68" y1="91.44" x2="492.76" y2="91.44" width="0.1524" layer="91"/>
<junction x="487.68" y="91.44"/>
<label x="492.76" y="91.44" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="Q11" gate="G$1" pin="D"/>
<wire x1="513.08" y1="33.02" x2="513.08" y2="35.56" width="0.1524" layer="91"/>
<wire x1="513.08" y1="33.02" x2="520.7" y2="33.02" width="0.1524" layer="91"/>
<label x="520.7" y="33.02" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="DONE_G" class="0">
<segment>
<pinref part="Q10" gate="G$1" pin="D"/>
<pinref part="R44" gate="G$1" pin="1"/>
<pinref part="Q11" gate="G$1" pin="G"/>
<wire x1="487.68" y1="35.56" x2="487.68" y2="40.64" width="0.1524" layer="91"/>
<wire x1="487.68" y1="40.64" x2="497.84" y2="40.64" width="0.1524" layer="91"/>
<wire x1="497.84" y1="40.64" x2="505.46" y2="40.64" width="0.1524" layer="91"/>
<junction x="497.84" y="40.64"/>
</segment>
</net>
<net name="RTC_VDD" class="0">
<segment>
<pinref part="R56" gate="G$1" pin="2"/>
<wire x1="472.44" y1="401.32" x2="477.52" y2="401.32" width="0.1524" layer="91"/>
<pinref part="C54" gate="G$1" pin="2"/>
<wire x1="477.52" y1="401.32" x2="482.6" y2="401.32" width="0.1524" layer="91"/>
<junction x="477.52" y="401.32"/>
<wire x1="482.6" y1="401.32" x2="482.6" y2="403.86" width="0.1524" layer="91"/>
<label x="482.6" y="403.86" size="1.27" layer="95" rot="R90" xref="yes"/>
<wire x1="482.6" y1="401.32" x2="487.68" y2="401.32" width="0.1524" layer="91"/>
<junction x="482.6" y="401.32"/>
<pinref part="C28" gate="G$1" pin="2"/>
<wire x1="487.68" y1="401.32" x2="510.54" y2="401.32" width="0.1524" layer="91"/>
<junction x="487.68" y="401.32"/>
<pinref part="U2" gate="G$1" pin="VDD"/>
</segment>
<segment>
<pinref part="R50" gate="G$1" pin="1"/>
<wire x1="553.72" y1="383.54" x2="561.34" y2="383.54" width="0.1524" layer="91"/>
<wire x1="561.34" y1="383.54" x2="568.96" y2="383.54" width="0.1524" layer="91"/>
<wire x1="568.96" y1="383.54" x2="568.96" y2="388.62" width="0.1524" layer="91"/>
<pinref part="Q18" gate="G$1" pin="S"/>
<junction x="561.34" y="383.54"/>
<wire x1="561.34" y1="383.54" x2="561.34" y2="381" width="0.1524" layer="91"/>
<wire x1="561.34" y1="381" x2="566.42" y2="381" width="0.1524" layer="91"/>
<label x="566.42" y="381" size="1.27" layer="95" xref="yes"/>
</segment>
<segment>
<pinref part="R58" gate="G$1" pin="2"/>
<wire x1="574.04" y1="320.04" x2="574.04" y2="325.12" width="0.1524" layer="91"/>
<label x="574.04" y="325.12" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
<segment>
<pinref part="R59" gate="G$1" pin="2"/>
<wire x1="619.76" y1="320.04" x2="619.76" y2="325.12" width="0.1524" layer="91"/>
<label x="619.76" y="325.12" size="1.27" layer="95" rot="R90" xref="yes"/>
</segment>
</net>
<net name="VBACKUP" class="0">
<segment>
<wire x1="535.94" y1="386.08" x2="535.94" y2="383.54" width="0.1524" layer="91"/>
<pinref part="R57" gate="G$1" pin="2"/>
<pinref part="U2" gate="G$1" pin="VBACKUP"/>
</segment>
</net>
<net name="RTC_SCL" class="0">
<segment>
<wire x1="535.94" y1="401.32" x2="541.02" y2="401.32" width="0.1524" layer="91"/>
<label x="541.02" y="401.32" size="1.27" layer="95" xref="yes"/>
<pinref part="U2" gate="G$1" pin="SCL"/>
</segment>
<segment>
<pinref part="Q22" gate="G$1" pin="D"/>
<wire x1="563.88" y1="304.8" x2="563.88" y2="309.88" width="0.1524" layer="91"/>
<wire x1="563.88" y1="309.88" x2="574.04" y2="309.88" width="0.1524" layer="91"/>
<pinref part="R58" gate="G$1" pin="1"/>
<wire x1="574.04" y1="309.88" x2="579.12" y2="309.88" width="0.1524" layer="91"/>
<junction x="574.04" y="309.88"/>
<label x="579.12" y="309.88" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
<net name="RTC_SDA" class="0">
<segment>
<wire x1="535.94" y1="398.78" x2="541.02" y2="398.78" width="0.1524" layer="91"/>
<label x="541.02" y="398.78" size="1.27" layer="95" xref="yes"/>
<pinref part="U2" gate="G$1" pin="SDA"/>
</segment>
<segment>
<pinref part="Q23" gate="G$1" pin="D"/>
<wire x1="609.6" y1="304.8" x2="609.6" y2="309.88" width="0.1524" layer="91"/>
<wire x1="609.6" y1="309.88" x2="619.76" y2="309.88" width="0.1524" layer="91"/>
<pinref part="R59" gate="G$1" pin="1"/>
<wire x1="619.76" y1="309.88" x2="624.84" y2="309.88" width="0.1524" layer="91"/>
<junction x="619.76" y="309.88"/>
<label x="624.84" y="309.88" size="1.27" layer="95" xref="yes"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
<compatibility>
<note version="8.2" severity="warning">
Since Version 8.2, EAGLE supports online libraries. The ids
of those online libraries will not be understood (or retained)
with this version.
</note>
</compatibility>
</eagle>
