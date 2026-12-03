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
.SUBCKT MUX2 vdd! gnd! Y D0 SB D1 S
** N=12 EP=7 IP=0 FDC=12
M0 3 SB 2 gnd! nenm L=6e-07 W=3e-06 $X=2400 $Y=3000 $D=73
M1 gnd! D0 3 gnd! nenm L=6e-07 W=3e-06 $X=5100 $Y=3000 $D=73
M2 5 D1 gnd! gnd! nenm L=6e-07 W=3e-06 $X=7800 $Y=3000 $D=73
M3 6 S 5 gnd! nenm L=6e-07 W=3e-06 $X=10500 $Y=3000 $D=73
M4 7 2 gnd! gnd! nenm L=6e-07 W=3e-06 $X=15900 $Y=3000 $D=73
M5 Y 6 7 gnd! nenm L=6e-07 W=3e-06 $X=18600 $Y=3000 $D=73
M6 2 SB vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=2400 $Y=12000 $D=74
M7 vdd! D0 2 vdd! pepm L=6e-07 W=4.8e-06 $X=5100 $Y=12000 $D=74
M8 6 D1 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=7800 $Y=12000 $D=74
M9 vdd! S 6 vdd! pepm L=6e-07 W=4.8e-06 $X=10500 $Y=12000 $D=74
M10 Y 2 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=15900 $Y=12000 $D=74
M11 vdd! 6 Y vdd! pepm L=6e-07 W=4.8e-06 $X=18600 $Y=12000 $D=74
.ENDS
***************************************
