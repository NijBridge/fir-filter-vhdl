# FIR Filter – Baseline Hardware Results

## Target configuration
- FPGA: Lattice ECP5 25K
- Package: CABGA381
- Target frequency: 100 MHz (10 ns clock period)

## Resource utilisation

| Resource | Used | Available | Utilisation |
|---|---:|---:|---:|
| LUTs (TRELLIS_COMB) | 1221 | 24288 | 5% |
| DSP blocks (MULT18X18D) | 16 | 28 | 57% |
| Flip-flops (TRELLIS_FF) | 272 | 24288 | 1% |

## Timing
- Reported maximum frequency: 39.35 MHz
- Target frequency: 100 MHz
- Timing target achieved: No

## Observations
- DSP blocks account for 57% of available multiplier resources.
- Combinational logic utilisation is relatively low at 5%.
- Flip-flop utilisation is 1%.
- The reported maximum frequency is below the 100 MHz target.
- This implementation provides a baseline for subsequent optimisation.

## Toolchain
- GHDL: VHDL synthesis to Verilog.
- Yosys: Logic synthesis and ECP5 technology mapping.
- nextpnr-ecp5: Placement, routing and timing analysis.