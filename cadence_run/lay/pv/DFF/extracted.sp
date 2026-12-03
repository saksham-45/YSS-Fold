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
** N=17 EP=6 IP=0 FDC=26
M0 3 6 2 gnd! nenm L=6e-07 W=3e-06 $X=2400 $Y=3000 $D=73
M1 gnd! 7 3 gnd! nenm L=6e-07 W=3e-06 $X=5100 $Y=3000 $D=73
M2 5 2 gnd! gnd! nenm L=6e-07 W=3e-06 $X=7800 $Y=3000 $D=73
M3 6 CLK 5 gnd! nenm L=6e-07 W=3e-06 $X=10500 $Y=3000 $D=73
M4 8 D 7 gnd! nenm L=6e-07 W=3e-06 $X=15900 $Y=3000 $D=73
M5 gnd! 11 8 gnd! nenm L=6e-07 W=3e-06 $X=18600 $Y=3000 $D=73
M6 9 6 gnd! gnd! nenm L=6e-07 W=3e-06 $X=21300 $Y=3000 $D=73
M7 10 CLK 9 gnd! nenm L=6e-07 W=3e-06 $X=24000 $Y=3000 $D=73
M8 11 7 10 gnd! nenm L=6e-07 W=3e-06 $X=26700 $Y=3000 $D=73
M9 13 QB Q gnd! nenm L=6e-07 W=3e-06 $X=32100 $Y=3000 $D=73
M10 gnd! 6 13 gnd! nenm L=6e-07 W=3e-06 $X=34800 $Y=3000 $D=73
M11 14 Q gnd! gnd! nenm L=6e-07 W=3e-06 $X=37500 $Y=3000 $D=73
M12 QB 11 14 gnd! nenm L=6e-07 W=3e-06 $X=40200 $Y=3000 $D=73
M13 2 6 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=2400 $Y=12000 $D=74
M14 vdd! 7 2 vdd! pepm L=6e-07 W=4.8e-06 $X=5100 $Y=12000 $D=74
M15 6 2 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=7800 $Y=12000 $D=74
M16 vdd! CLK 6 vdd! pepm L=6e-07 W=4.8e-06 $X=10500 $Y=12000 $D=74
M17 7 D vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=15900 $Y=12000 $D=74
M18 vdd! 11 7 vdd! pepm L=6e-07 W=4.8e-06 $X=18600 $Y=12000 $D=74
M19 11 6 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=21300 $Y=12000 $D=74
M20 vdd! CLK 11 vdd! pepm L=6e-07 W=4.8e-06 $X=24000 $Y=12000 $D=74
M21 11 7 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=26700 $Y=12000 $D=74
M22 Q QB vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=32100 $Y=12000 $D=74
M23 vdd! 6 Q vdd! pepm L=6e-07 W=4.8e-06 $X=34800 $Y=12000 $D=74
M24 QB Q vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=37500 $Y=12000 $D=74
M25 vdd! 11 QB vdd! pepm L=6e-07 W=4.8e-06 $X=40200 $Y=12000 $D=74
.ENDS
***************************************
