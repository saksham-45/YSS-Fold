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
.SUBCKT NAND2 vdd! gnd! Y A B
** N=6 EP=5 IP=0 FDC=4
M0 3 A gnd! gnd! nenm L=6e-07 W=3e-06 $X=2400 $Y=3000 $D=73
M1 Y B 3 gnd! nenm L=6e-07 W=3e-06 $X=5100 $Y=3000 $D=73
M2 Y A vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=2400 $Y=12000 $D=74
M3 vdd! B Y vdd! pepm L=6e-07 W=4.8e-06 $X=5100 $Y=12000 $D=74
.ENDS
***************************************
