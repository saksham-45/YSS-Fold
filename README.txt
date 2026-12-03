CDA 4213 / CIS 6930 Final Project: 14 x 14 array multiplier (team YSS Fold)

cadence_run/        Cadence run directory
  yssfold/          Virtuoso library: schematic, symbol and layout of INV, NAND2, NAND3, FA, AFA, DFF, MUX2, MULT14
  cds.lib           library definitions (open with: virtuoso &, library yssfold)
  cdl/MULT14.cdl    CDL netlist exported from the Virtuoso schematics
  lay/MULT14_oa.gds layout streamed out of Virtuoso; lay/pv/<cell>/ Calibre DRC (drc.sum) and LVS (lvs.rep)
  lay/pex/          Calibre xRC extracted netlists used for post-layout simulation
  stim_*.scs        Spectre stimulus; post_*.scs post-layout simulation decks (run from cadence_run/,
                    e.g. spectre post_MULT14_normal.scs)
  r_*.txt, o_*.out  pre-layout (schematic) results and logs; post/r_*.txt, post/<run>/ post-layout results and logs
  img/              pictures exported from Virtuoso and ViVA
results/            summaries of the DRC, LVS and simulation results
figures/            figures used in the report
Raw waveform databases (psf, about 6 GB) are not included; the Spectre decks above regenerate them.
