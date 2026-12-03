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
.SUBCKT INV vdd! gnd! Y A
** N=4 EP=4 IP=0 FDC=2
M0 Y A gnd! gnd! nenm L=6e-07 W=3e-06 $X=2400 $Y=3000 $D=73
M1 Y A vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=2400 $Y=12000 $D=74
.ENDS
***************************************
