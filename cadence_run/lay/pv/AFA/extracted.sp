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
.SUBCKT AFA vdd! gnd! CO S B A CI SI
** N=23 EP=8 IP=0 FDC=34
M0 3 B 2 gnd! nenm L=6e-07 W=3e-06 $X=2400 $Y=3000 $D=73
M1 gnd! A 3 gnd! nenm L=6e-07 W=3e-06 $X=5100 $Y=3000 $D=73
M2 5 2 gnd! gnd! nenm L=6e-07 W=3e-06 $X=7800 $Y=3000 $D=73
M3 gnd! 5 6 gnd! nenm L=6e-07 W=3e-06 $X=13200 $Y=3000 $D=73
M4 6 SI gnd! gnd! nenm L=6e-07 W=3e-06 $X=15900 $Y=3000 $D=73
M5 7 CI 6 gnd! nenm L=6e-07 W=3e-06 $X=18600 $Y=3000 $D=73
M6 8 SI 7 gnd! nenm L=6e-07 W=3e-06 $X=21300 $Y=3000 $D=73
M7 gnd! 5 8 gnd! nenm L=6e-07 W=3e-06 $X=24000 $Y=3000 $D=73
M8 CO 7 gnd! gnd! nenm L=6e-07 W=3e-06 $X=26700 $Y=3000 $D=73
M9 gnd! 13 S gnd! nenm L=6e-07 W=3e-06 $X=32100 $Y=3000 $D=73
M10 11 5 gnd! gnd! nenm L=6e-07 W=3e-06 $X=34800 $Y=3000 $D=73
M11 12 SI 11 gnd! nenm L=6e-07 W=3e-06 $X=37500 $Y=3000 $D=73
M12 13 CI 12 gnd! nenm L=6e-07 W=3e-06 $X=40200 $Y=3000 $D=73
M13 14 7 13 gnd! nenm L=6e-07 W=3e-06 $X=42900 $Y=3000 $D=73
M14 gnd! 5 14 gnd! nenm L=6e-07 W=3e-06 $X=45600 $Y=3000 $D=73
M15 14 SI gnd! gnd! nenm L=6e-07 W=3e-06 $X=48300 $Y=3000 $D=73
M16 gnd! CI 14 gnd! nenm L=6e-07 W=3e-06 $X=51000 $Y=3000 $D=73
M17 2 B vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=2400 $Y=12000 $D=74
M18 vdd! A 2 vdd! pepm L=6e-07 W=4.8e-06 $X=5100 $Y=12000 $D=74
M19 5 2 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=7800 $Y=12000 $D=74
M20 vdd! 5 15 vdd! pepm L=6e-07 W=4.8e-06 $X=13200 $Y=12000 $D=74
M21 15 SI vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=15900 $Y=12000 $D=74
M22 7 CI 15 vdd! pepm L=6e-07 W=4.8e-06 $X=18600 $Y=12000 $D=74
M23 16 SI 7 vdd! pepm L=6e-07 W=4.8e-06 $X=21300 $Y=12000 $D=74
M24 vdd! 5 16 vdd! pepm L=6e-07 W=4.8e-06 $X=24000 $Y=12000 $D=74
M25 CO 7 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=26700 $Y=12000 $D=74
M26 vdd! 13 S vdd! pepm L=6e-07 W=4.8e-06 $X=32100 $Y=12000 $D=74
M27 17 5 vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=34800 $Y=12000 $D=74
M28 18 SI 17 vdd! pepm L=6e-07 W=4.8e-06 $X=37500 $Y=12000 $D=74
M29 13 CI 18 vdd! pepm L=6e-07 W=4.8e-06 $X=40200 $Y=12000 $D=74
M30 19 7 13 vdd! pepm L=6e-07 W=4.8e-06 $X=42900 $Y=12000 $D=74
M31 vdd! 5 19 vdd! pepm L=6e-07 W=4.8e-06 $X=45600 $Y=12000 $D=74
M32 19 SI vdd! vdd! pepm L=6e-07 W=4.8e-06 $X=48300 $Y=12000 $D=74
M33 vdd! CI 19 vdd! pepm L=6e-07 W=4.8e-06 $X=51000 $Y=12000 $D=74
.ENDS
***************************************
