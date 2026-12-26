# Task 03: Simulate Testbench — Simulated Digital Controller

**VLSI Design Internship (Curriculum V2) | SWYNEX Technologies**

## 1. Overview
This task builds on the synthesizable Verilog controller from Task 02 (`controller.v`) by implementing and running a **self-checking Verilog testbench** (`controller_tb.v`) in **Xilinx Vivado 2024.2 (XSim)**. The testbench automatically drives all 16 input combinations from `practice-data.csv` plus 2 synthetic edge cases and compares expected versus observed outputs.

## 2. Folder Structure & Workflow
The original supplied files are kept untouched in `original/`, while the RTL, testbench, and simulation evidence are stored separately:

```text
task03-simulate-testbench/
├── original/
│   ├── practice-data.csv        # Untouched 16-row supplied dataset
│   └── data-dictionary.csv      # Untouched field definitions
├── working/
│   ├── controller.v             # Synthesizable RTL (from Task 02)
│   ├── controller_tb.v          # Self-checking testbench (T01–T16 + synthetic cases)
│   └── validation-template.csv  # Recorded validation cases and evidence links
├── evidence/
│   ├── waveform.png             # Vivado XSim behavioral waveform (0–196 ns)
│   └── sim_log.txt              # Sanitized Tcl console output (18/18 PASSED)
└── README.md                    # Setup, assumptions, results, and reproduction steps
