# fir-filter-vhdl
Fixed-point FIR digital filter implemented in VHDL, with Python and FPGA synthesis.


# FIR Filter — VHDL Implementation

## Overview

A digital Finite Impulse Response (FIR) filter implemented
in VHDL, with a Python-based reference model.

The project explores digital signal processing, fixed-point
arithmetic, hardware design, simulation and FPGA synthesis.

## Project Structure

- `rtl/` — VHDL hardware implementation
- `tb/` — VHDL testbenches
- `model/` — Python reference model
- `docs/` — Technical documentation
- `build/` — Generated build and simulation outputs

## Tools & Technologies

- VHDL
- GHDL — simulation
- Yosys — synthesis
- nextpnr-ecp5 — place and route
- GTKWave — waveform analysis
- Python — NumPy, SciPy, Matplotlib

## Project Status

Phase 1: Development environment setup.

## Objectives

- Design an FIR filter using Python.
- Implement the filter in synthesizable VHDL.
- Develop testbenches to verify functionality.
- Compare hardware simulation against the Python model.
- Synthesise and evaluate the resulting hardware design.
