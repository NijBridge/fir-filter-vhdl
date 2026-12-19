"""
Golden reference model for the 16-tap fixed-point FIR filter.

SPEC (the VHDL must match this exactly):
  - 16 taps, input samples are 16-bit signed integers
  - coefficients are 16-bit signed, Q1.15 (real value = integer / 32768)
  - product = 32 bits, accumulator = 36 bits (32 + 4 bits for summing 16 terms)
  - output = accumulator shifted right by 15 (arithmetic), saturated to 16 bits
  - history starts at zero; h[0] multiplies the newest sample
  - this model has NO latency: one output per input. The testbench handles
    the pipeline delay of the hardware when it compares.

Run from the repo's top folder:  python model/fir_model.py
"""
from pathlib import Path

import numpy as np
from scipy.signal import firwin, lfilter
import matplotlib
matplotlib.use("Agg")          # save figures to file, no window needed
import matplotlib.pyplot as plt

# ---------------- spec constants ----------------
TAPS = 16
COEF_FRAC = 15                 # Q1.15 - we store numbers from -1 to 0.99999694... as integer/2^15
ACC_BITS = 36                  # num of bits needed to store result of 16 x 16 bit multiplication (32)+ 4 for adds
MIN16 = -(1 << 15)             # -32768 bitwise shifts to left
MAX16 = (1 << 15) - 1          #  32767

ROOT = Path(__file__).resolve().parent.parent
VEC_DIR = ROOT / "tb" / "vectors"
DOCS_DIR = ROOT / "docs"


def saturate(v): #if calculated number outside min16/max16 range we just lock it down to max/min if its + or -ve
    return max(MIN16, min(MAX16, v))


def make_coeffs(taps=TAPS, cutoff=0.25): #cutoff freq is proportion of nyquist freq (which is 0.5 sampling freq)
# lows pass design generates coeffs then turns them to Q1.15 form and saturates if needed
    h_float = firwin(taps, cutoff)     #generates list of coeffs and quantised coeffs
    h_int = [saturate(int(round(c * (1 << COEF_FRAC)))) for c in h_float]
    return h_float, h_int


def make_input(n=1000, seed=1):
# create input signal that is filtered
    rng = np.random.default_rng(seed)
    t = np.arange(n)
    x = (6000 * np.sin(2 * np.pi * 0.02 * t)
         + 6000 * np.sin(2 * np.pi * 0.35 * t)
         + rng.normal(0, 300, n))
    x = [int(v) for v in np.round(x)]
    assert all(MIN16 <= v <= MAX16 for v in x) #input exceeds 16-bit range
    return x

#actual fir calculation below

def fir_int(x, h):
# we assume any signal before register is filled up is 0
    y = []
    for n in range(len(x)):
        acc = 0
        for k in range(len(h)):
            if n - k >= 0:
                acc += h[k] * x[n - k] #accumulator stores running sum product total
        # the 36-bit accumulator must never overflow
        assert -(1 << (ACC_BITS - 1)) <= acc < (1 << (ACC_BITS - 1)), \
            f"accumulator overflow at n={n}"
        # Python's >> on ints is an arithmetic shift (rounds toward minus
        # infinity), the same as shift_right on a signed value in VHDL.
        y.append(saturate(acc >> COEF_FRAC))# since coeffs were quantised to be scaled by 2^15, 
    return y                                   # we need to shift right by 2^15 which is what >> does


def write_vectors(x, y, prefix=""):
    """One signed decimal integer per line, ready for VHDL textio."""
    VEC_DIR.mkdir(parents=True, exist_ok=True)
    (VEC_DIR / f"{prefix}input.txt").write_text("\n".join(map(str, x)) + "\n")
    (VEC_DIR / f"{prefix}expected.txt").write_text("\n".join(map(str, y)) + "\n")


def vhdl_coeff_array(h):#generates coeff array that can be used in vhdl
    """Text to paste into rtl/fir.vhd. Needs this type declared there:
         type coeff_array is array (0 to 15) of signed(15 downto 0);"""
    lines = ["constant COEFFS : coeff_array := ("]
    for i, c in enumerate(h):
        sep = "," if i < len(h) - 1 else ""
        lines.append(f"  {i} => to_signed({c}, 16){sep}")
    lines.append(");")
    return "\n".join(lines) + "\n"


def main():
    h_float, h = make_coeffs()
    print("Integer coefficients:", h)
    print("Sum of coefficients:", sum(h), "(close to 32768 means DC gain ~1)")

    x = make_input()
    y = fir_int(x, h)

    #check 1: integer model agrees with floating-point filter
    y_float = lfilter(h_float, 1.0, x)
    max_diff = max(abs(a - b) for a, b in zip(y, y_float))
    print(f"Max |integer - float| difference: {max_diff:.2f} LSB")
    assert max_diff < 10, "integer model does not match the float filter"

    #check 2: impulse response gives the coefficients (tap order)
    imp = [MAX16] + [0] * (TAPS + 3)
    y_imp = fir_int(imp, h)
    for k in range(TAPS):
        assert y_imp[k] == (h[k] * MAX16) >> COEF_FRAC, f"tap {k} wrong"
    assert all(v == 0 for v in y_imp[TAPS:]), "impulse response too long"
    print("Impulse test passed")

    n_sat = sum(1 for v in y if v in (MIN16, MAX16))
    print(f"Saturated outputs: {n_sat} of {len(y)}")

    #write files
    write_vectors(x, y)
    (ROOT / "model" / "coeffs_vhdl.txt").write_text(vhdl_coeff_array(h))
    print(f"Wrote {len(x)} lines to {VEC_DIR / 'input.txt'} and expected.txt")
    print("Wrote model/coeffs_vhdl.txt (paste into the VHDL)")

    #plot
    DOCS_DIR.mkdir(exist_ok=True)
    fig, ax = plt.subplots(figsize=(9, 4))
    ax.plot(x[:200], label="input", alpha=0.6)
    ax.plot(y[:200], label="filtered output", linewidth=2)
    ax.set_xlabel("sample")
    ax.set_ylabel("value (16-bit integer)")
    ax.legend()
    ax.set_title("16-tap FIR: input vs filtered output")
    fig.tight_layout()
    fig.savefig(DOCS_DIR / "fir_model_plot.png", dpi=150)
    print("Wrote docs/fir_model_plot.png")


if __name__ == "__main__":
    main()