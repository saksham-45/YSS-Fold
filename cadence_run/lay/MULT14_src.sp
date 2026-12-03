.GLOBAL vdd! gnd!
.SUBCKT INV Y A
MMP0 Y A vdd! vdd! pepm L=0.6u W=4.8u
MMN0 Y A gnd! gnd! nenm L=0.6u W=3.0u
.ENDS
.SUBCKT NAND2 Y A B
MMPA Y A vdd! vdd! pepm L=0.6u W=4.8u
MMPB Y B vdd! vdd! pepm L=0.6u W=4.8u
MMn0A n0 A gnd! gnd! nenm L=0.6u W=3.0u
MMn1B Y B n0 gnd! nenm L=0.6u W=3.0u
.ENDS
.SUBCKT NAND3 Y A B C
MMPA Y A vdd! vdd! pepm L=0.6u W=4.8u
MMPB Y B vdd! vdd! pepm L=0.6u W=4.8u
MMPC Y C vdd! vdd! pepm L=0.6u W=4.8u
MMn0A n0 A gnd! gnd! nenm L=0.6u W=3.0u
MMn1B n1 B n0 gnd! nenm L=0.6u W=3.0u
MMn2C Y C n1 gnd! nenm L=0.6u W=3.0u
.ENDS
.SUBCKT FA S CO A B CI
MMcpa0A cpa0 A vdd! vdd! pepm L=0.6u W=4.8u
MMcpa0B cpa0 B vdd! vdd! pepm L=0.6u W=4.8u
MMcpa1CI COB CI cpa0 vdd! pepm L=0.6u W=4.8u
MMcpb0A cpb0 A vdd! vdd! pepm L=0.6u W=4.8u
MMcpb1B COB B cpb0 vdd! pepm L=0.6u W=4.8u
MMspa0A spa0 A vdd! vdd! pepm L=0.6u W=4.8u
MMspa0B spa0 B vdd! vdd! pepm L=0.6u W=4.8u
MMspa0CI spa0 CI vdd! vdd! pepm L=0.6u W=4.8u
MMspa1COB SB COB spa0 vdd! pepm L=0.6u W=4.8u
MMspb0A spb0 A vdd! vdd! pepm L=0.6u W=4.8u
MMspb1B spb1 B spb0 vdd! pepm L=0.6u W=4.8u
MMspb2CI SB CI spb1 vdd! pepm L=0.6u W=4.8u
MMcna0A cna0 A gnd! gnd! nenm L=0.6u W=3.0u
MMcna0B cna0 B gnd! gnd! nenm L=0.6u W=3.0u
MMcna1CI COB CI cna0 gnd! nenm L=0.6u W=3.0u
MMcnb0A cnb0 A gnd! gnd! nenm L=0.6u W=3.0u
MMcnb1B COB B cnb0 gnd! nenm L=0.6u W=3.0u
MMsna0A sna0 A gnd! gnd! nenm L=0.6u W=3.0u
MMsna0B sna0 B gnd! gnd! nenm L=0.6u W=3.0u
MMsna0CI sna0 CI gnd! gnd! nenm L=0.6u W=3.0u
MMsna1COB SB COB sna0 gnd! nenm L=0.6u W=3.0u
MMsnb0A snb0 A gnd! gnd! nenm L=0.6u W=3.0u
MMsnb1B snb1 B snb0 gnd! nenm L=0.6u W=3.0u
MMsnb2CI SB CI snb1 gnd! nenm L=0.6u W=3.0u
XI1 CO COB INV
XI2 S SB INV
.ENDS
.SUBCKT AFA S CO A B SI CI
XG1 N A B NAND2
XG2 G N INV
XFA S CO G SI CI FA
.ENDS
.SUBCKT DFF Q QB D CLK
XG1 N1 N4 N2 NAND2
XG2 N2 N1 CLK NAND2
XG3 N3 N2 CLK N4 NAND3
XG4 N4 N3 D NAND2
XG5 Q N2 QB NAND2
XG6 QB Q N3 NAND2
.ENDS
.SUBCKT MUX2 Y D0 D1 S SB
XM1 A D0 SB NAND2
XM2 B D1 S NAND2
XM3 Y A B NAND2
.ENDS
.SUBCKT MULT14 CLK X_IN Y_IN LOAD TEST P_OUT
XC1 testb TEST INV
XC2 ldb LOAD testb NAND2
XC3 ld ldb INV
XXR0 xq0 xqb0 X_IN CLK DFF
XXB0 x0 xqb0 INV
XYR0 yq0 yqb0 yd0 CLK DFF
XYB0 y0 yqb0 INV
XXR1 xq1 xqb1 xq0 CLK DFF
XXB1 x1 xqb1 INV
XYR1 yq1 yqb1 yq0 CLK DFF
XYB1 y1 yqb1 INV
XXR2 xq2 xqb2 xq1 CLK DFF
XXB2 x2 xqb2 INV
XYR2 yq2 yqb2 yq1 CLK DFF
XYB2 y2 yqb2 INV
XXR3 xq3 xqb3 xq2 CLK DFF
XXB3 x3 xqb3 INV
XYR3 yq3 yqb3 yq2 CLK DFF
XYB3 y3 yqb3 INV
XXR4 xq4 xqb4 xq3 CLK DFF
XXB4 x4 xqb4 INV
XYR4 yq4 yqb4 yq3 CLK DFF
XYB4 y4 yqb4 INV
XXR5 xq5 xqb5 xq4 CLK DFF
XXB5 x5 xqb5 INV
XYR5 yq5 yqb5 yq4 CLK DFF
XYB5 y5 yqb5 INV
XXR6 xq6 xqb6 xq5 CLK DFF
XXB6 x6 xqb6 INV
XYR6 yq6 yqb6 yq5 CLK DFF
XYB6 y6 yqb6 INV
XXR7 xq7 xqb7 xq6 CLK DFF
XXB7 x7 xqb7 INV
XYR7 yq7 yqb7 yq6 CLK DFF
XYB7 y7 yqb7 INV
XXR8 xq8 xqb8 xq7 CLK DFF
XXB8 x8 xqb8 INV
XYR8 yq8 yqb8 yq7 CLK DFF
XYB8 y8 yqb8 INV
XXR9 xq9 xqb9 xq8 CLK DFF
XXB9 x9 xqb9 INV
XYR9 yq9 yqb9 yq8 CLK DFF
XYB9 y9 yqb9 INV
XXR10 xq10 xqb10 xq9 CLK DFF
XXB10 x10 xqb10 INV
XYR10 yq10 yqb10 yq9 CLK DFF
XYB10 y10 yqb10 INV
XXR11 xq11 xqb11 xq10 CLK DFF
XXB11 x11 xqb11 INV
XYR11 yq11 yqb11 yq10 CLK DFF
XYB11 y11 yqb11 INV
XXR12 xq12 xqb12 xq11 CLK DFF
XXB12 x12 xqb12 INV
XYR12 yq12 yqb12 yq11 CLK DFF
XYB12 y12 yqb12 INV
XXR13 xq13 xqb13 xq12 CLK DFF
XXB13 x13 xqb13 INV
XYR13 yq13 yqb13 yq12 CLK DFF
XYB13 y13 yqb13 INV
XSM yd0 Y_IN xq13 TEST testb MUX2
XA0_0 s0_0 c0_0 y0 x0 gnd! gnd! AFA
XA0_1 s0_1 c0_1 y1 x0 gnd! gnd! AFA
XA0_2 s0_2 c0_2 y2 x0 gnd! gnd! AFA
XA0_3 s0_3 c0_3 y3 x0 gnd! gnd! AFA
XA0_4 s0_4 c0_4 y4 x0 gnd! gnd! AFA
XA0_5 s0_5 c0_5 y5 x0 gnd! gnd! AFA
XA0_6 s0_6 c0_6 y6 x0 gnd! gnd! AFA
XA0_7 s0_7 c0_7 y7 x0 gnd! gnd! AFA
XA0_8 s0_8 c0_8 y8 x0 gnd! gnd! AFA
XA0_9 s0_9 c0_9 y9 x0 gnd! gnd! AFA
XA0_10 s0_10 c0_10 y10 x0 gnd! gnd! AFA
XA0_11 s0_11 c0_11 y11 x0 gnd! gnd! AFA
XA0_12 s0_12 c0_12 y12 x0 gnd! gnd! AFA
XA0_13 s0_13 c0_13 y13 x0 gnd! gnd! AFA
XA1_0 s1_0 c1_0 y0 x1 s0_1 c0_0 AFA
XA1_1 s1_1 c1_1 y1 x1 s0_2 c0_1 AFA
XA1_2 s1_2 c1_2 y2 x1 s0_3 c0_2 AFA
XA1_3 s1_3 c1_3 y3 x1 s0_4 c0_3 AFA
XA1_4 s1_4 c1_4 y4 x1 s0_5 c0_4 AFA
XA1_5 s1_5 c1_5 y5 x1 s0_6 c0_5 AFA
XA1_6 s1_6 c1_6 y6 x1 s0_7 c0_6 AFA
XA1_7 s1_7 c1_7 y7 x1 s0_8 c0_7 AFA
XA1_8 s1_8 c1_8 y8 x1 s0_9 c0_8 AFA
XA1_9 s1_9 c1_9 y9 x1 s0_10 c0_9 AFA
XA1_10 s1_10 c1_10 y10 x1 s0_11 c0_10 AFA
XA1_11 s1_11 c1_11 y11 x1 s0_12 c0_11 AFA
XA1_12 s1_12 c1_12 y12 x1 s0_13 c0_12 AFA
XA1_13 s1_13 c1_13 y13 x1 gnd! c0_13 AFA
XA2_0 s2_0 c2_0 y0 x2 s1_1 c1_0 AFA
XA2_1 s2_1 c2_1 y1 x2 s1_2 c1_1 AFA
XA2_2 s2_2 c2_2 y2 x2 s1_3 c1_2 AFA
XA2_3 s2_3 c2_3 y3 x2 s1_4 c1_3 AFA
XA2_4 s2_4 c2_4 y4 x2 s1_5 c1_4 AFA
XA2_5 s2_5 c2_5 y5 x2 s1_6 c1_5 AFA
XA2_6 s2_6 c2_6 y6 x2 s1_7 c1_6 AFA
XA2_7 s2_7 c2_7 y7 x2 s1_8 c1_7 AFA
XA2_8 s2_8 c2_8 y8 x2 s1_9 c1_8 AFA
XA2_9 s2_9 c2_9 y9 x2 s1_10 c1_9 AFA
XA2_10 s2_10 c2_10 y10 x2 s1_11 c1_10 AFA
XA2_11 s2_11 c2_11 y11 x2 s1_12 c1_11 AFA
XA2_12 s2_12 c2_12 y12 x2 s1_13 c1_12 AFA
XA2_13 s2_13 c2_13 y13 x2 gnd! c1_13 AFA
XA3_0 s3_0 c3_0 y0 x3 s2_1 c2_0 AFA
XA3_1 s3_1 c3_1 y1 x3 s2_2 c2_1 AFA
XA3_2 s3_2 c3_2 y2 x3 s2_3 c2_2 AFA
XA3_3 s3_3 c3_3 y3 x3 s2_4 c2_3 AFA
XA3_4 s3_4 c3_4 y4 x3 s2_5 c2_4 AFA
XA3_5 s3_5 c3_5 y5 x3 s2_6 c2_5 AFA
XA3_6 s3_6 c3_6 y6 x3 s2_7 c2_6 AFA
XA3_7 s3_7 c3_7 y7 x3 s2_8 c2_7 AFA
XA3_8 s3_8 c3_8 y8 x3 s2_9 c2_8 AFA
XA3_9 s3_9 c3_9 y9 x3 s2_10 c2_9 AFA
XA3_10 s3_10 c3_10 y10 x3 s2_11 c2_10 AFA
XA3_11 s3_11 c3_11 y11 x3 s2_12 c2_11 AFA
XA3_12 s3_12 c3_12 y12 x3 s2_13 c2_12 AFA
XA3_13 s3_13 c3_13 y13 x3 gnd! c2_13 AFA
XA4_0 s4_0 c4_0 y0 x4 s3_1 c3_0 AFA
XA4_1 s4_1 c4_1 y1 x4 s3_2 c3_1 AFA
XA4_2 s4_2 c4_2 y2 x4 s3_3 c3_2 AFA
XA4_3 s4_3 c4_3 y3 x4 s3_4 c3_3 AFA
XA4_4 s4_4 c4_4 y4 x4 s3_5 c3_4 AFA
XA4_5 s4_5 c4_5 y5 x4 s3_6 c3_5 AFA
XA4_6 s4_6 c4_6 y6 x4 s3_7 c3_6 AFA
XA4_7 s4_7 c4_7 y7 x4 s3_8 c3_7 AFA
XA4_8 s4_8 c4_8 y8 x4 s3_9 c3_8 AFA
XA4_9 s4_9 c4_9 y9 x4 s3_10 c3_9 AFA
XA4_10 s4_10 c4_10 y10 x4 s3_11 c3_10 AFA
XA4_11 s4_11 c4_11 y11 x4 s3_12 c3_11 AFA
XA4_12 s4_12 c4_12 y12 x4 s3_13 c3_12 AFA
XA4_13 s4_13 c4_13 y13 x4 gnd! c3_13 AFA
XA5_0 s5_0 c5_0 y0 x5 s4_1 c4_0 AFA
XA5_1 s5_1 c5_1 y1 x5 s4_2 c4_1 AFA
XA5_2 s5_2 c5_2 y2 x5 s4_3 c4_2 AFA
XA5_3 s5_3 c5_3 y3 x5 s4_4 c4_3 AFA
XA5_4 s5_4 c5_4 y4 x5 s4_5 c4_4 AFA
XA5_5 s5_5 c5_5 y5 x5 s4_6 c4_5 AFA
XA5_6 s5_6 c5_6 y6 x5 s4_7 c4_6 AFA
XA5_7 s5_7 c5_7 y7 x5 s4_8 c4_7 AFA
XA5_8 s5_8 c5_8 y8 x5 s4_9 c4_8 AFA
XA5_9 s5_9 c5_9 y9 x5 s4_10 c4_9 AFA
XA5_10 s5_10 c5_10 y10 x5 s4_11 c4_10 AFA
XA5_11 s5_11 c5_11 y11 x5 s4_12 c4_11 AFA
XA5_12 s5_12 c5_12 y12 x5 s4_13 c4_12 AFA
XA5_13 s5_13 c5_13 y13 x5 gnd! c4_13 AFA
XA6_0 s6_0 c6_0 y0 x6 s5_1 c5_0 AFA
XA6_1 s6_1 c6_1 y1 x6 s5_2 c5_1 AFA
XA6_2 s6_2 c6_2 y2 x6 s5_3 c5_2 AFA
XA6_3 s6_3 c6_3 y3 x6 s5_4 c5_3 AFA
XA6_4 s6_4 c6_4 y4 x6 s5_5 c5_4 AFA
XA6_5 s6_5 c6_5 y5 x6 s5_6 c5_5 AFA
XA6_6 s6_6 c6_6 y6 x6 s5_7 c5_6 AFA
XA6_7 s6_7 c6_7 y7 x6 s5_8 c5_7 AFA
XA6_8 s6_8 c6_8 y8 x6 s5_9 c5_8 AFA
XA6_9 s6_9 c6_9 y9 x6 s5_10 c5_9 AFA
XA6_10 s6_10 c6_10 y10 x6 s5_11 c5_10 AFA
XA6_11 s6_11 c6_11 y11 x6 s5_12 c5_11 AFA
XA6_12 s6_12 c6_12 y12 x6 s5_13 c5_12 AFA
XA6_13 s6_13 c6_13 y13 x6 gnd! c5_13 AFA
XA7_0 s7_0 c7_0 y0 x7 s6_1 c6_0 AFA
XA7_1 s7_1 c7_1 y1 x7 s6_2 c6_1 AFA
XA7_2 s7_2 c7_2 y2 x7 s6_3 c6_2 AFA
XA7_3 s7_3 c7_3 y3 x7 s6_4 c6_3 AFA
XA7_4 s7_4 c7_4 y4 x7 s6_5 c6_4 AFA
XA7_5 s7_5 c7_5 y5 x7 s6_6 c6_5 AFA
XA7_6 s7_6 c7_6 y6 x7 s6_7 c6_6 AFA
XA7_7 s7_7 c7_7 y7 x7 s6_8 c6_7 AFA
XA7_8 s7_8 c7_8 y8 x7 s6_9 c6_8 AFA
XA7_9 s7_9 c7_9 y9 x7 s6_10 c6_9 AFA
XA7_10 s7_10 c7_10 y10 x7 s6_11 c6_10 AFA
XA7_11 s7_11 c7_11 y11 x7 s6_12 c6_11 AFA
XA7_12 s7_12 c7_12 y12 x7 s6_13 c6_12 AFA
XA7_13 s7_13 c7_13 y13 x7 gnd! c6_13 AFA
XA8_0 s8_0 c8_0 y0 x8 s7_1 c7_0 AFA
XA8_1 s8_1 c8_1 y1 x8 s7_2 c7_1 AFA
XA8_2 s8_2 c8_2 y2 x8 s7_3 c7_2 AFA
XA8_3 s8_3 c8_3 y3 x8 s7_4 c7_3 AFA
XA8_4 s8_4 c8_4 y4 x8 s7_5 c7_4 AFA
XA8_5 s8_5 c8_5 y5 x8 s7_6 c7_5 AFA
XA8_6 s8_6 c8_6 y6 x8 s7_7 c7_6 AFA
XA8_7 s8_7 c8_7 y7 x8 s7_8 c7_7 AFA
XA8_8 s8_8 c8_8 y8 x8 s7_9 c7_8 AFA
XA8_9 s8_9 c8_9 y9 x8 s7_10 c7_9 AFA
XA8_10 s8_10 c8_10 y10 x8 s7_11 c7_10 AFA
XA8_11 s8_11 c8_11 y11 x8 s7_12 c7_11 AFA
XA8_12 s8_12 c8_12 y12 x8 s7_13 c7_12 AFA
XA8_13 s8_13 c8_13 y13 x8 gnd! c7_13 AFA
XA9_0 s9_0 c9_0 y0 x9 s8_1 c8_0 AFA
XA9_1 s9_1 c9_1 y1 x9 s8_2 c8_1 AFA
XA9_2 s9_2 c9_2 y2 x9 s8_3 c8_2 AFA
XA9_3 s9_3 c9_3 y3 x9 s8_4 c8_3 AFA
XA9_4 s9_4 c9_4 y4 x9 s8_5 c8_4 AFA
XA9_5 s9_5 c9_5 y5 x9 s8_6 c8_5 AFA
XA9_6 s9_6 c9_6 y6 x9 s8_7 c8_6 AFA
XA9_7 s9_7 c9_7 y7 x9 s8_8 c8_7 AFA
XA9_8 s9_8 c9_8 y8 x9 s8_9 c8_8 AFA
XA9_9 s9_9 c9_9 y9 x9 s8_10 c8_9 AFA
XA9_10 s9_10 c9_10 y10 x9 s8_11 c8_10 AFA
XA9_11 s9_11 c9_11 y11 x9 s8_12 c8_11 AFA
XA9_12 s9_12 c9_12 y12 x9 s8_13 c8_12 AFA
XA9_13 s9_13 c9_13 y13 x9 gnd! c8_13 AFA
XA10_0 s10_0 c10_0 y0 x10 s9_1 c9_0 AFA
XA10_1 s10_1 c10_1 y1 x10 s9_2 c9_1 AFA
XA10_2 s10_2 c10_2 y2 x10 s9_3 c9_2 AFA
XA10_3 s10_3 c10_3 y3 x10 s9_4 c9_3 AFA
XA10_4 s10_4 c10_4 y4 x10 s9_5 c9_4 AFA
XA10_5 s10_5 c10_5 y5 x10 s9_6 c9_5 AFA
XA10_6 s10_6 c10_6 y6 x10 s9_7 c9_6 AFA
XA10_7 s10_7 c10_7 y7 x10 s9_8 c9_7 AFA
XA10_8 s10_8 c10_8 y8 x10 s9_9 c9_8 AFA
XA10_9 s10_9 c10_9 y9 x10 s9_10 c9_9 AFA
XA10_10 s10_10 c10_10 y10 x10 s9_11 c9_10 AFA
XA10_11 s10_11 c10_11 y11 x10 s9_12 c9_11 AFA
XA10_12 s10_12 c10_12 y12 x10 s9_13 c9_12 AFA
XA10_13 s10_13 c10_13 y13 x10 gnd! c9_13 AFA
XA11_0 s11_0 c11_0 y0 x11 s10_1 c10_0 AFA
XA11_1 s11_1 c11_1 y1 x11 s10_2 c10_1 AFA
XA11_2 s11_2 c11_2 y2 x11 s10_3 c10_2 AFA
XA11_3 s11_3 c11_3 y3 x11 s10_4 c10_3 AFA
XA11_4 s11_4 c11_4 y4 x11 s10_5 c10_4 AFA
XA11_5 s11_5 c11_5 y5 x11 s10_6 c10_5 AFA
XA11_6 s11_6 c11_6 y6 x11 s10_7 c10_6 AFA
XA11_7 s11_7 c11_7 y7 x11 s10_8 c10_7 AFA
XA11_8 s11_8 c11_8 y8 x11 s10_9 c10_8 AFA
XA11_9 s11_9 c11_9 y9 x11 s10_10 c10_9 AFA
XA11_10 s11_10 c11_10 y10 x11 s10_11 c10_10 AFA
XA11_11 s11_11 c11_11 y11 x11 s10_12 c10_11 AFA
XA11_12 s11_12 c11_12 y12 x11 s10_13 c10_12 AFA
XA11_13 s11_13 c11_13 y13 x11 gnd! c10_13 AFA
XA12_0 s12_0 c12_0 y0 x12 s11_1 c11_0 AFA
XA12_1 s12_1 c12_1 y1 x12 s11_2 c11_1 AFA
XA12_2 s12_2 c12_2 y2 x12 s11_3 c11_2 AFA
XA12_3 s12_3 c12_3 y3 x12 s11_4 c11_3 AFA
XA12_4 s12_4 c12_4 y4 x12 s11_5 c11_4 AFA
XA12_5 s12_5 c12_5 y5 x12 s11_6 c11_5 AFA
XA12_6 s12_6 c12_6 y6 x12 s11_7 c11_6 AFA
XA12_7 s12_7 c12_7 y7 x12 s11_8 c11_7 AFA
XA12_8 s12_8 c12_8 y8 x12 s11_9 c11_8 AFA
XA12_9 s12_9 c12_9 y9 x12 s11_10 c11_9 AFA
XA12_10 s12_10 c12_10 y10 x12 s11_11 c11_10 AFA
XA12_11 s12_11 c12_11 y11 x12 s11_12 c11_11 AFA
XA12_12 s12_12 c12_12 y12 x12 s11_13 c11_12 AFA
XA12_13 s12_13 c12_13 y13 x12 gnd! c11_13 AFA
XA13_0 s13_0 c13_0 y0 x13 s12_1 c12_0 AFA
XA13_1 s13_1 c13_1 y1 x13 s12_2 c12_1 AFA
XA13_2 s13_2 c13_2 y2 x13 s12_3 c12_2 AFA
XA13_3 s13_3 c13_3 y3 x13 s12_4 c12_3 AFA
XA13_4 s13_4 c13_4 y4 x13 s12_5 c12_4 AFA
XA13_5 s13_5 c13_5 y5 x13 s12_6 c12_5 AFA
XA13_6 s13_6 c13_6 y6 x13 s12_7 c12_6 AFA
XA13_7 s13_7 c13_7 y7 x13 s12_8 c12_7 AFA
XA13_8 s13_8 c13_8 y8 x13 s12_9 c12_8 AFA
XA13_9 s13_9 c13_9 y9 x13 s12_10 c12_9 AFA
XA13_10 s13_10 c13_10 y10 x13 s12_11 c12_10 AFA
XA13_11 s13_11 c13_11 y11 x13 s12_12 c12_11 AFA
XA13_12 s13_12 c13_12 y12 x13 s12_13 c12_12 AFA
XA13_13 s13_13 c13_13 y13 x13 gnd! c12_13 AFA
XCPA0 p14 cc0 s13_1 c13_0 gnd! FA
XCPA1 p15 cc1 s13_2 c13_1 cc0 FA
XCPA2 p16 cc2 s13_3 c13_2 cc1 FA
XCPA3 p17 cc3 s13_4 c13_3 cc2 FA
XCPA4 p18 cc4 s13_5 c13_4 cc3 FA
XCPA5 p19 cc5 s13_6 c13_5 cc4 FA
XCPA6 p20 cc6 s13_7 c13_6 cc5 FA
XCPA7 p21 cc7 s13_8 c13_7 cc6 FA
XCPA8 p22 cc8 s13_9 c13_8 cc7 FA
XCPA9 p23 cc9 s13_10 c13_9 cc8 FA
XCPA10 p24 cc10 s13_11 c13_10 cc9 FA
XCPA11 p25 cc11 s13_12 c13_11 cc10 FA
XCPA12 p26 cc12 s13_13 c13_12 cc11 FA
XCPA13 p27 cc13 gnd! c13_13 cc12 FA
XPM0 pd0 yq13 s0_0 ld ldb MUX2
XPR0 pq0 pqb0 pd0 CLK DFF
XPM1 pd1 pq0 s1_0 ld ldb MUX2
XPR1 pq1 pqb1 pd1 CLK DFF
XPM2 pd2 pq1 s2_0 ld ldb MUX2
XPR2 pq2 pqb2 pd2 CLK DFF
XPM3 pd3 pq2 s3_0 ld ldb MUX2
XPR3 pq3 pqb3 pd3 CLK DFF
XPM4 pd4 pq3 s4_0 ld ldb MUX2
XPR4 pq4 pqb4 pd4 CLK DFF
XPM5 pd5 pq4 s5_0 ld ldb MUX2
XPR5 pq5 pqb5 pd5 CLK DFF
XPM6 pd6 pq5 s6_0 ld ldb MUX2
XPR6 pq6 pqb6 pd6 CLK DFF
XPM7 pd7 pq6 s7_0 ld ldb MUX2
XPR7 pq7 pqb7 pd7 CLK DFF
XPM8 pd8 pq7 s8_0 ld ldb MUX2
XPR8 pq8 pqb8 pd8 CLK DFF
XPM9 pd9 pq8 s9_0 ld ldb MUX2
XPR9 pq9 pqb9 pd9 CLK DFF
XPM10 pd10 pq9 s10_0 ld ldb MUX2
XPR10 pq10 pqb10 pd10 CLK DFF
XPM11 pd11 pq10 s11_0 ld ldb MUX2
XPR11 pq11 pqb11 pd11 CLK DFF
XPM12 pd12 pq11 s12_0 ld ldb MUX2
XPR12 pq12 pqb12 pd12 CLK DFF
XPM13 pd13 pq12 s13_0 ld ldb MUX2
XPR13 pq13 pqb13 pd13 CLK DFF
XPM14 pd14 pq13 p14 ld ldb MUX2
XPR14 pq14 pqb14 pd14 CLK DFF
XPM15 pd15 pq14 p15 ld ldb MUX2
XPR15 pq15 pqb15 pd15 CLK DFF
XPM16 pd16 pq15 p16 ld ldb MUX2
XPR16 pq16 pqb16 pd16 CLK DFF
XPM17 pd17 pq16 p17 ld ldb MUX2
XPR17 pq17 pqb17 pd17 CLK DFF
XPM18 pd18 pq17 p18 ld ldb MUX2
XPR18 pq18 pqb18 pd18 CLK DFF
XPM19 pd19 pq18 p19 ld ldb MUX2
XPR19 pq19 pqb19 pd19 CLK DFF
XPM20 pd20 pq19 p20 ld ldb MUX2
XPR20 pq20 pqb20 pd20 CLK DFF
XPM21 pd21 pq20 p21 ld ldb MUX2
XPR21 pq21 pqb21 pd21 CLK DFF
XPM22 pd22 pq21 p22 ld ldb MUX2
XPR22 pq22 pqb22 pd22 CLK DFF
XPM23 pd23 pq22 p23 ld ldb MUX2
XPR23 pq23 pqb23 pd23 CLK DFF
XPM24 pd24 pq23 p24 ld ldb MUX2
XPR24 pq24 pqb24 pd24 CLK DFF
XPM25 pd25 pq24 p25 ld ldb MUX2
XPR25 pq25 pqb25 pd25 CLK DFF
XPM26 pd26 pq25 p26 ld ldb MUX2
XPR26 pq26 pqb26 pd26 CLK DFF
XPM27 pd27 pq26 p27 ld ldb MUX2
XPR27 P_OUT pqb27 pd27 CLK DFF
.ENDS
