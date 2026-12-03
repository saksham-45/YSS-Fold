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
.SUBCKT FA vdd! gnd! CO S A CI B
** N=47 EP=7 IP=0 FDC=28
M0 gnd! A 2 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=4.8e-12 PD=5.1e-06 PS=9.2e-06 NRD=0.35 NRS=0.533333 $X=2400 $Y=3000 $D=79
M1 2 B gnd! gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=5100 $Y=3000 $D=79
M2 4 CI 2 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=7800 $Y=3000 $D=79
M3 5 B 4 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=10500 $Y=3000 $D=79
M4 gnd! A 5 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=13200 $Y=3000 $D=79
M5 CO 4 gnd! gnd! nenm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06 PS=5.1e-06 NRD=0.533333 NRS=0.35 $X=15900 $Y=3000 $D=79
M6 gnd! 10 S gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=4.8e-12 PD=5.1e-06 PS=9.2e-06 NRD=0.35 NRS=0.533333 $X=21300 $Y=3000 $D=79
M7 8 A gnd! gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=24000 $Y=3000 $D=79
M8 9 B 8 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=26700 $Y=3000 $D=79
M9 10 CI 9 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=29400 $Y=3000 $D=79
M10 11 4 10 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=32100 $Y=3000 $D=79
M11 gnd! A 11 gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=34800 $Y=3000 $D=79
M12 11 B gnd! gnd! nenm L=6e-07 W=3e-06 AD=3.15e-12 AS=3.15e-12 PD=5.1e-06 PS=5.1e-06 NRD=0.35 NRS=0.35 $X=37500 $Y=3000 $D=79
M13 gnd! CI 11 gnd! nenm L=6e-07 W=3e-06 AD=4.8e-12 AS=3.15e-12 PD=9.2e-06 PS=5.1e-06 NRD=0.533333 NRS=0.35 $X=40200 $Y=3000 $D=79
M14 vdd! A 12 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=7.68e-12 PD=6.9e-06 PS=1.28e-05 NRD=0.21875 NRS=0.333333 $X=2400 $Y=12000 $D=81
M15 12 B vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=5100 $Y=12000 $D=81
M16 4 CI 12 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=7800 $Y=12000 $D=81
M17 13 B 4 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=10500 $Y=12000 $D=81
M18 vdd! A 13 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=13200 $Y=12000 $D=81
M19 CO 4 vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12 PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875 $X=15900 $Y=12000 $D=81
M20 vdd! 10 S vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=7.68e-12 PD=6.9e-06 PS=1.28e-05 NRD=0.21875 NRS=0.333333 $X=21300 $Y=12000 $D=81
M21 14 A vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=24000 $Y=12000 $D=81
M22 15 B 14 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=26700 $Y=12000 $D=81
M23 10 CI 15 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=29400 $Y=12000 $D=81
M24 16 4 10 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=32100 $Y=12000 $D=81
M25 vdd! A 16 vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=34800 $Y=12000 $D=81
M26 16 B vdd! vdd! pepm L=6e-07 W=4.8e-06 AD=5.04e-12 AS=5.04e-12 PD=6.9e-06 PS=6.9e-06 NRD=0.21875 NRS=0.21875 $X=37500 $Y=12000 $D=81
M27 vdd! CI 16 vdd! pepm L=6e-07 W=4.8e-06 AD=7.68e-12 AS=5.04e-12 PD=1.28e-05 PS=6.9e-06 NRD=0.333333 NRS=0.21875 $X=40200 $Y=12000 $D=81
.ENDS
***************************************
