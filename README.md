# YSS Fold: 14 × 14 Array Multiplier ASIC

CDA 4213 / CIS 6930 CMOS VLSI final project (USF, Fall 2026), team **YSS Fold**: Yamil Cruz-Perez and Saksham Srivastava.

A 14 × 14 unsigned array multiplier with serial input and output registers and a full scan chain. It was designed in Cadence Virtuoso, checked with Calibre and simulated in Spectre, in the AMI/ON C5 0.5 µm process (5 V, two metal layers).

| | |
|---|---|
| Operand width | N = 14 (28-bit product) |
| Die area | 881.6 × 647.5 µm (limit 900 × 900 µm) |
| Transistors | 8,924 (4,462 NMOS + 4,462 PMOS) |
| DRC | 0 errors, every cell and MULT14 |
| LVS | CORRECT, every cell and MULT14 |
| Fastest clock | 24 ns, post-layout, on the slowest operand pairs (23 ns fails) |
| Pins | CLK, X_IN, Y_IN, LOAD, TEST, P_OUT, VDD, GND |

## Architecture

The array is a carry-save multiplier: 14 × 14 slices, each an AND gate plus a full adder, followed by a 14-bit ripple carry-propagate adder. X and Y shift in serially, MSB first. The 28-bit product is loaded in parallel into the P register and shifts out on P_OUT. With TEST high, the X, Y and P registers form one 56-bit scan chain.

<p align="center"><img src="figures/fig_top_level.png" width="640" alt="Top-level block diagram"></p>
<p align="center"><img src="figures/fig_array.png" width="640" alt="Carry-save array, carry-propagate adder and registers for N = 4"></p>
<p align="center"><img src="figures/fig_registers.png" width="640" alt="X, Y and P registers, scan chain and control gates"></p>

| Cell | Circuit | Transistors |
|---|---|---|
| FA | 28-transistor mirror adder | 28 |
| AFA | AND gate + FA (one array slice) | 34 |
| DFF | six-NAND positive-edge D flip-flop | 26 |
| MUX2 | 2-to-1 multiplexer from three NAND2 | 12 |
| INV, NAND2 | static CMOS | 2, 4 |

## Schematics (Cadence Virtuoso)

Top level, MULT14 (326 instances), placed like the floorplan: Y register on top, X register on the left, the array, the carry-propagate adder row and the P register at the bottom.

![MULT14 schematic](figures/cadence/sch_MULT14.png)
![MULT14 schematic, detail](figures/cadence/sch_MULT14_zoom.png)

| Full adder (FA) | Array slice (AFA) |
|---|---|
| ![FA schematic](figures/cadence/sch_FA.png) | ![AFA schematic](figures/cadence/sch_AFA.png) |
| **D flip-flop (DFF)** | **Multiplexer (MUX2)** |
| ![DFF schematic](figures/cadence/sch_DFF.png) | ![MUX2 schematic](figures/cadence/sch_MUX2.png) |
| **Inverter (INV)** | **NAND2** |
| ![INV schematic](figures/cadence/sch_INV.png) | ![NAND2 schematic](figures/cadence/sch_NAND2.png) |

## Layout (Cadence Virtuoso)

![MULT14 layout](figures/cadence/lay_MULT14.png)

| FA | AFA | DFF |
|---|---|---|
| ![FA layout](figures/cadence/lay_FA.png) | ![AFA layout](figures/cadence/lay_AFA.png) | ![DFF layout](figures/cadence/lay_DFF.png) |
| **MUX2** | **INV** | **NAND2** |
| ![MUX2 layout](figures/cadence/lay_MUX2.png) | ![INV layout](figures/cadence/lay_INV.png) | ![NAND2 layout](figures/cadence/lay_NAND2.png) |

Calibre results for every cell are in [`results/pv_summary.txt`](results/pv_summary.txt). The full MULT14 reports are [`results/MULT14_drc.sum`](results/MULT14_drc.sum) and [`results/MULT14_lvs.rep`](results/MULT14_lvs.rep).

## Simulation (Spectre)

Every cell and MULT14 were simulated twice: from the Virtuoso schematic, and from the Calibre xRC netlist extracted from the layout, which includes parasitic capacitance. Typical models, VDD = 5 V, 27 °C. In every run each output is sampled 1 ns before the inputs change and compared with the expected value.

### Test vectors (8-bit operands, zero-extended to 14 bits)

| X × Y | Expected | Schematic | Layout, 100 ns clock | Layout, 24 ns clock |
|---|---|---|---|---|
| 0 × 0 | 0 | PASS | PASS | PASS |
| 0 × 255 | 0 | PASS | PASS | PASS |
| 1 × 255 | 255 | PASS | PASS | PASS |
| 12 × 29 | 348 | PASS | PASS | PASS |
| 19 × 91 | 1729 | PASS | PASS | PASS |
| 83 × 97 | 8051 | PASS | PASS | PASS |
| 170 × 204 | 34680 | PASS | PASS | PASS |
| 255 × 255 | 65025 | PASS | PASS | PASS |
| Scan: all ones (56 bits) | ffffffffffffff | PASS | PASS | PASS |
| Scan: 0101… (56 bits) | 55555555555555 | PASS | PASS | PASS |

Normal mode, post-layout:
![Normal mode waveforms](figures/cadence/wave_MULT14_normal.png)
![One multiplication, 12 × 29 = 348](figures/cadence/wave_MULT14_normal_zoom.png)

Test (scan) mode, post-layout:
![Test mode waveforms](figures/cadence/wave_MULT14_test.png)
![Scan detail](figures/cadence/wave_MULT14_test_zoom.png)

| FA | AFA | DFF |
|---|---|---|
| ![FA waveforms](figures/cadence/wave_FA.png) | ![AFA waveforms](figures/cadence/wave_AFA.png) | ![DFF waveforms](figures/cadence/wave_DFF.png) |

Clock sweep: the slowest operand pairs were run post-layout at clock periods from 16 to 100 ns. They pass at 24 ns and above, and one pair fails at 23 ns (`results/post_MULT14_wc_T*.txt`).

## Repository contents

```
cadence_run/          Cadence run directory
  cds.lib             library definitions (basic, analogLib, c5 PDK, yssfold)
  yssfold/            Virtuoso library: schematic, symbol and layout of every cell and MULT14
  cdl/MULT14.cdl      CDL netlist exported from the schematics
  lay/MULT14_oa.gds   layout streamed out of Virtuoso
  lay/pv/<cell>/      Calibre DRC (drc.sum) and LVS (lvs.rep)
  lay/pex/<cell>/     Calibre xRC extracted netlists
  stim_*.scs          Spectre stimulus
  post_*.scs          post-layout simulation decks
  r_*.txt, post/      pre- and post-layout results and Spectre logs
  img/                images exported from Virtuoso and ViVA
results/              DRC, LVS and simulation summaries
figures/              schematics, layouts, waveforms and block diagrams
```

To open the design on a machine with Cadence and the C5 PDK: `cd cadence_run; virtuoso &`, then open library `yssfold`, cell `MULT14` (views `schematic` and `layout`). To rerun a post-layout simulation: `cd cadence_run; spectre post_MULT14_normal.scs`. Raw waveform databases (about 6 GB) are not included; the decks regenerate them.
