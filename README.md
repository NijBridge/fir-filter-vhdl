# Pipelined fixed-point FIR filter in VHDL

A 16-tap fixed-point FIR filter written in VHDL, verified bit-exact against a Python reference model, and implemented for a Lattice ECP5 FPGA with an open-source flow (GHDL, Yosys, nextpnr). Pipelining raised the maximum clock frequency from 39 MHz to 139 MHz and halved the logic use.

> **Scope:** all results come from simulation and place-and-route. The design has not been run on a physical FPGA board.

## Results

| | Unpipelined baseline | Pipelined (this repo) |
|---|---:|---:|
| Fmax (MHz) | 39.35 | 139.04 |
| Latency (clock cycles) | 2 | 7 |
| Latency (ns, at each Fmax) | about 51 | about 50 |
| LUTs (TRELLIS_COMB) | 1221 | 589 |
| Flip-flops (TRELLIS_FF) | 272 | 1177 |
| DSP blocks (MULT18X18D) | 16 | 16 |
| Throughput | 1 sample per clock | 1 sample per clock |

- Fmax rose about 3.5 times, so throughput rose by the same factor (about 39 to about 139 million samples per second).
- Latency in cycles went up, but each cycle is much shorter, so the delay in nanoseconds is about the same.
- LUT use fell by about 52 percent: the unpipelined design summed 16 products in a chain of 15 wide additions, and the pipelined design uses a four-level adder tree with narrower early additions.
- Latency is counted with the clock edge that first captures the input sample as edge 1.
- The place-and-route target was 100 MHz, and nextpnr stops optimising once the target is met, so the pipelined figure may understate what the design can reach. Across several random seeds the result was TODO (range, for example 135 to 150 MHz).
- What limits Fmax now: TODO (one sentence from the critical path in `docs/reports/pnr_v2.log`).

Full table, method and caveats: [docs/results.md](docs/results.md).

## Design

The filter computes `y[n] = sum of h[k] * x[n-k]` for k = 0 to 15.

| Item | Value |
|---|---|
| Taps | 16 (low-pass, designed with `scipy.signal.firwin`, cutoff 0.25 of Nyquist) |
| Input and output | 16-bit signed |
| Coefficients | 16-bit signed, Q1.15 (integer / 32768) |
| Product | 32 bits |
| Accumulator | 36 bits (32 plus 4 for summing 16 products) |
| Output | accumulator shifted right by 15 (arithmetic), saturated to 16 bits |

Pipeline structure, one register stage per arrow, with a new sample accepted every clock:

```
din -> [shift register, 16 taps] -> [16 multipliers] -> [8 adders] -> [4 adders]
    -> [2 adders] -> [1 adder] -> [shift right 15 + saturate] -> dout
```

The adders form a tree (16 to 8 to 4 to 2 to 1) instead of a chain, so each stage contains one addition. A sample's result appears on `dout` 6 clock edges after the edge that captures it.

![Input and filtered output of the Python reference model](docs/fir_model_plot.png)

## Verification

- `model/fir_model.py` is a Python integer model with the same widths, shift and saturation rule as the hardware. It writes 1000 test samples and the expected outputs to `tb/vectors/`.
- `tb/tb_fir.vhd` is a self-checking testbench. It drives the samples into the filter, compares every output with the expected value and prints `PASS` or `FAIL`.
- Result: all 1000 outputs match bit-exactly.
- The testbench takes the pipeline latency as a generic (`LAT`, default 6). The design passes at 6 and fails at 5 and 7, which shows that the check is sensitive to timing and not loosely aligned.
- The integer model also agrees with the floating-point filter to within a few least-significant bits, and an impulse test confirms the tap order.

## How to run

Requires [OSS CAD Suite](https://github.com/YosysHQ/oss-cad-suite-build/releases) (GHDL, Yosys, nextpnr-ecp5, GTKWave) and Python 3. Run every command from the repository's top folder.

**1. Generate test vectors and coefficients**

```
pip install -r requirements.txt
python model/fir_model.py
```

**2. Simulate**

```
mkdir build
ghdl -a --std=08 rtl/fir.vhd tb/tb_fir.vhd
ghdl -e --std=08 tb_fir
ghdl -r --std=08 tb_fir --wave=build/fir.ghw
```

Expected last line: `PASS: all 1000 outputs match (LAT = 6)`. To see it fail, add `-gLAT=5` to the last command. View waveforms with `gtkwave build/fir.ghw`.

**3. Synthesise and place-and-route (ECP5)**

```
ghdl --synth --std=08 --out=verilog rtl/fir.vhd -e fir > build/fir_synth.v
yosys -l build/yosys.log -p "read_verilog build/fir_synth.v; synth_ecp5 -top fir -json build/fir.json"
nextpnr-ecp5 --25k --package CABGA381 --json build/fir.json --freq 100 --lpf-allow-unconstrained --timing-allow-fail --log build/pnr.log
```

The cell counts are at the end of `build/yosys.log`, and the final line containing `Max frequency` in `build/pnr.log` is Fmax. GHDL converts the VHDL to Verilog first because the Yosys GHDL plugin would not load in the Windows build used here. Where the plugin works, `yosys -m ghdl` can read the VHDL directly.

## Repository layout

- `rtl/` - the synthesisable VHDL design (`fir.vhd`)
- `tb/` - the testbench and test vectors
- `model/` - the Python reference model and coefficient generator
- `docs/` - results, reports and figures
- `build/` - generated outputs (not tracked)

## Limitations and future work

- Simulation and place-and-route only, with no physical board.
- Saturation is implemented but not yet covered by a test vector, because the current input never overflows the output range.
- Edge-case vectors (impulse, step, full-scale values) are not yet in the test suite.
- The tap count and data width are fixed. Making them generics is planned.
- Coefficients are constants. Exploiting their symmetry could roughly halve the multipliers.
- Next planned extension: an Ethernet, IPv4 and UDP parser in front of the filter.

## Tools

VHDL (2008), GHDL, Yosys, nextpnr-ecp5, GTKWave, Python (NumPy, SciPy, Matplotlib).

## Licence

MIT. See [LICENSE](LICENSE).
