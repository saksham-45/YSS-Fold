* File: FA.pex.sp
* Created: Thu Nov 26 16:40:03 2026
* Program "Calibre xRC"
* Version "v2014.4_18.13"
* 
.subckt FA  vdd! gnd! CO S A CI B
* 
MMcna0A cna0 A gnd! gnd! enm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06
+ PS=5.1e-06 NRD=0.533333 NRS=0.35
MMcna0B cna0 B gnd! gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMcna1CI COB CI cna0 gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMcnb1B COB B cnb0 gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMcnb0A cnb0 A gnd! gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
mXI1/MMN0 CO COB gnd! gnd! enm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06
+ PS=5.1e-06 NRD=0.533333 NRS=0.35
mXI2/MMN0 S SB gnd! gnd! enm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06
+ PS=5.1e-06 NRD=0.533333 NRS=0.35
MMsnb0A snb0 A gnd! gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMsnb1B snb1 B snb0 gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMsnb2CI SB CI snb1 gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMsna1COB SB COB sna0 gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12
+ PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35
MMsna0A sna0 A gnd! gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMsna0B sna0 B gnd! gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06
+ PS=5.1e-06 NRD=0.35 NRS=0.35
MMsna0CI sna0 CI gnd! gnd! enm L=6e-07 W=3e-06 AD=3.15e-12 AS=4.8e-12 PD=5.1e-06
+ PS=9.2e-06 NRD=0.35 NRS=0.533333
MMcpa0A cpa0 A vdd! vdd! epm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12
+ PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875
MMcpa0B cpa0 B vdd! vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMcpa1CI COB CI cpa0 vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMcpb1B COB B cpb0 vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06
+ PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMcpb0A cpb0 A vdd! vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
mXI1/MMP0 CO COB vdd! vdd! epm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12
+ PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875
mXI2/MMP0 S SB vdd! vdd! epm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12
+ PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875
MMspb0A spb0 A vdd! vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMspb1B spb1 B spb0 vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMspb2CI SB CI spb1 vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMspa1COB SB COB spa0 vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMspa0A spa0 A vdd! vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMspa0B spa0 B vdd! vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12
+ PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875
MMspa0CI spa0 CI vdd! vdd! epm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=7.68e-12
+ PD=6.9e-06 PS=1.28e-05 NRD=0.21875 NRS=0.333333
c_5 cna0 0 1.81224f
c_20 COB 0 5.98934f
c_26 cnb0 0 0.239794f
c_34 CO 0 1.70279f
c_41 S 0 1.69335f
c_46 snb0 0 0.238163f
c_52 snb1 0 0.194372f
c_63 SB 0 3.23209f
c_69 sna0 0 1.71276f
c_74 cpa0 0 1.97141f
c_79 cpb0 0 0.400251f
c_85 spb0 0 0.421401f
c_91 spb1 0 0.310804f
c_97 spa0 0 2.1332f
c_113 A 0 10.8833f
c_128 CI 0 7.96202f
c_145 B 0 10.2581f
*
.include "FA.pex.sp.FA.pxi"
*
.ends
*
*
