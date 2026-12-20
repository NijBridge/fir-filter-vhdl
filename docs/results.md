# Results

Implementation results for the 16-tap FIR filter, targeting a Lattice ECP5 (25k device, CABGA381 package) using Yosys and nextpnr. These are place-and-route results, not measurements on a physical board.

## Comparison

| | Unpipelined baseline | Pipelined |
|---|---:|---:|
| Fmax (MHz) | 39.35 | 139.04 |
| Latency (clock cycles) | 2 | 7 |
| Latency (ns, at each Fmax) | 50.8 | 50.3 |
| LUTs (TRELLIS_COMB) | 1221 | 589 |
| Flip-flops (TRELLIS_FF) | 272 | 1177 |
| DSP blocks (MULT18X18D) | 16 | 16 |
| LUT utilisation (of 24288) | 5% | 2% |
| Flip-flop utilisation (of 24288) | 1% | 5% |
| DSP utilisation (of 28) | 57% | 57% |

Derived figures:

- Fmax ratio: 139.04 / 39.35 = 3.53
- LUT reduction: (1221 - 589) / 1221 = 52%
- Extra flip-flops: 1177 - 272 = 905

Latency is counted with the clock edge that first captures the sample as edge 1. The latency in nanoseconds is the number of cycles divided by Fmax.

## Method

Each design goes through three steps, run from the repository's top folder:

```
ghdl --synth --std=08 --out=verilog rtl/fir.vhd -e fir > build/fir_synth.v
yosys -l build/yosys.log -p "read_verilog build/fir_synth.v; synth_ecp5 -top fir -json build/fir.json"
nextpnr-ecp5 --25k --package CABGA381 --json build/fir.json --freq 100 --lpf-allow-unconstrained --timing-allow-fail --log build/pnr.log
```

- Resource counts come from the last statistics block in the Yosys log.
- Fmax is the last `Max frequency` line in the nextpnr log, which is the figure after routing.
- Pins are left unconstrained (`--lpf-allow-unconstrained`), and the timing figure is for the register-to-register paths.

Note: nextpnr stops optimising once the target frequency is met. The baseline missed its 100 MHz target, so its figure is close to what the tool could achieve. The pipelined design exceeded 100 MHz, so the higher-target runs are the fairer measure of it.

## Observations

- **Throughput:** both versions accept one sample per clock, so throughput scales with Fmax.
- **Latency:** adding register stages increased the latency in cycles from 2 to 7, but the cycle time shrank by a similar factor, so the latency in nanoseconds is about 50 ns in both.
- **Logic:** the unpipelined design added the 16 products in a chain of 15 wide additions. The pipelined design uses a four-level tree whose early levels are narrower, which needs fewer LUTs.
- **Flip-flops:** the pipeline registers account for the extra 905. The count is below the roughly 1018 extra bits written in the VHDL, and one possible reason is that the tool absorbed some product registers into the DSP blocks' built-in output registers. This has not been confirmed.
- **DSP blocks:** all 16 multipliers were mapped to DSP blocks in both versions, even though the coefficients are constants.

## Caveats

- Place-and-route only. The design has not been run on a physical FPGA board.
- Saturation logic is implemented but has not been exercised by a test vector.
- The unpipelined baseline code is not kept in this repository. Its numbers come from the earlier version of the design, using the same flow, and are given as a baseline only.

## Raw reports

The tool logs are in [`reports/`](reports/):

- `yosys_v1.log` and `pnr_v1.log` (unpipelined baseline)
- `yosys_v2.log` and `pnr_v2.log` (pipelined)