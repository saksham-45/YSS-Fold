* SPICE NETLIST
***************************************

.SUBCKT probe TERM1
.ENDS
***************************************
.SUBCKT thru TERM1 TERM2
.ENDS
***************************************
.SUBCKT v12 TERM1
.ENDS
***************************************
.SUBCKT v20 TERM1
.ENDS
***************************************
.SUBCKT ext TERM1
.ENDS
***************************************
.SUBCKT anmvhb G SD B
.ENDS
***************************************
.SUBCKT enmesq G D S B NW
.ENDS
***************************************
.SUBCKT schd PLUS MINUS SUBSTRATE
.ENDS
***************************************
.SUBCKT LDD G S D B
.ENDS
***************************************
.SUBCKT LDDN G S D B
.ENDS
***************************************
.SUBCKT LDDP G S D B
.ENDS
***************************************
.SUBCKT DFF vdd! gnd! Q QB CLK D
** N=43 EP=6 IP=0 FDC=26
M0 3 6 2 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=4.8e-12 PD=5.1e-06 PS=9.2e-06 NRD=0.35 NRS=0.533333 $X=2400 $Y=3000 $D=79
M1 gnd! 7 3 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=5100 $Y=3000 $D=79
M2 5 2 gnd! gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=7800 $Y=3000 $D=79
M3 6 CLK 5 gnd! nenm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06 PS=5.1e-06 NRD=0.533333 NRS=0.35 $X=10500 $Y=3000 $D=79
M4 8 D 7 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=4.8e-12 PD=5.1e-06 PS=9.2e-06 NRD=0.35 NRS=0.533333 $X=15900 $Y=3000 $D=79
M5 gnd! 11 8 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=18600 $Y=3000 $D=79
M6 9 6 gnd! gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=21300 $Y=3000 $D=79
M7 10 CLK 9 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=24000 $Y=3000 $D=79
M8 11 7 10 gnd! nenm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06 PS=5.1e-06 NRD=0.533333 NRS=0.35 $X=26700 $Y=3000 $D=79
M9 13 QB Q gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=4.8e-12 PD=5.1e-06 PS=9.2e-06 NRD=0.35 NRS=0.533333 $X=32100 $Y=3000 $D=79
M10 gnd! 6 13 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=34800 $Y=3000 $D=79
M11 14 Q gnd! gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=37500 $Y=3000 $D=79
M12 QB 11 14 gnd! nenm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06 PS=5.1e-06 NRD=0.533333 NRS=0.35 $X=40200 $Y=3000 $D=79
M13 2 6 vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=7.68e-12 PD=6.9e-06 PS=1.28e-05 NRD=0.21875 NRS=0.333333 $X=2400 $Y=12000 $D=81
M14 vdd! 7 2 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=5100 $Y=12000 $D=81
M15 6 2 vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=7800 $Y=12000 $D=81
M16 vdd! CLK 6 vdd! pepm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12 PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875 $X=10500 $Y=12000 $D=81
M17 7 D vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=7.68e-12 PD=6.9e-06 PS=1.28e-05 NRD=0.21875 NRS=0.333333 $X=15900 $Y=12000 $D=81
M18 vdd! 11 7 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=18600 $Y=12000 $D=81
M19 11 6 vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=21300 $Y=12000 $D=81
M20 vdd! CLK 11 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=24000 $Y=12000 $D=81
M21 11 7 vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12 PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875 $X=26700 $Y=12000 $D=81
M22 Q QB vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=7.68e-12 PD=6.9e-06 PS=1.28e-05 NRD=0.21875 NRS=0.333333 $X=32100 $Y=12000 $D=81
M23 vdd! 6 Q vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=34800 $Y=12000 $D=81
M24 QB Q vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=37500 $Y=12000 $D=81
M25 vdd! 11 QB vdd! pepm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12 PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875 $X=40200 $Y=12000 $D=81
.ENDS
***************************************
