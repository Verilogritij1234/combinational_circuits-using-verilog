Repository Name: combinational-logic-asic-portfolio
Repository Description: A professional VLSI portfolio of fundamental combinational logic blocks, featuring Verilog RTL, verification testbenches, and open-source ASIC physical design flows (Yosys/OpenROAD) targeting standard cell libraries.

-----------------------------------------------------------------------------

# Combinational Logic & ASIC Design Portfolio ⚡

This repository contains a comprehensive suite of fundamental combinational digital logic circuits implemented in Verilog. Designed to showcase a complete RTL-to-GDSII methodology, it bridges the gap between hardware description and physical silicon layout. 

The projects utilize industry-standard open-source EDA tools to synthesize the behavioral and structural RTL into gate-level netlists and physical layouts (Place and Route), utilizing both Skywater 130nm and Nangate 45nm Process Design Kits (PDKs).

## 📂 Repository Structure & Implemented Modules

### Arithmetic & Logic Blocks
*   **Adders:** `Full_Adder.v`, `half_adder.v`
*   **Basic Gates:** `and_gate.v` (Includes Nangate 45nm physical layouts: `nangate_and_gate.def`, `netlist_nangate_and_gate.v`)

### Comparators
A deep dive into magnitude comparison logic, highly optimized for physical implementation.
*   **4-Bit Magnitude Comparator:** `4_bit_magnitude_comp.v`
*   **N-Bit Parameterized Comparator:** `nbit_comparator.v`
*   **Additional Comparator Logic:** `comparator.v`, `comparator_2.v`
*   **ASIC Flow Outputs:** Extensive Sky130 synthesis netlists (`4_bit_magnitude_comp_sky_netlist.json`, `netlist_sky_4_bit_magnitude_comp.v`, `pnr_netlist_4_bit_magnitude_comp.v`) and PnR layout artifacts (`4_bit_magnitude_comp.def`, `sky_4_bit_magnitude_comp.def`, `comparator.def`).

### Multiplexers
*   **Data Routing:** `Multiplexer.v`, `mux_using_behaviour.v`
*   **ASIC Flow Outputs:** Synthesized netlists targeting Skywater (`dex_mux_sky_netlist.json`, `netlist_sky_dex_mux.v`).

## 💻 Toolchain & Prerequisites

To simulate the RTL and run the physical design pipelines, the following toolchain is required:

*   **Simulation & Verification:** Icarus Verilog (`iverilog`) and GTKWave (for `.vcd` waveform inspection).
*   **Logic Synthesis:** Yosys (Generates `.json` and `.v` structural gate-level netlists).
*   **Physical Design (PnR):** OpenROAD (Executes `.tcl` scripts to generate `.def` macro layouts).

## 🚀 Usage 

### Running RTL Simulations
Every module includes a dedicated testbench (`_tb.v`) and expected output log (`.out`). Compile the Verilog source alongside its testbench to verify functionality.
```bash
# Example for simulating the N-Bit Comparator
iverilog -o comp_sim nbit_comparator.v nbit_comparator_tb.v
vvp comp_sim
```

### Executing the ASIC Flow
Automation scripts are provided to drive the Yosys and OpenROAD logic synthesis and placement pipelines. 
```bash
# Execute the physical design flow 
openroad my_flow.tcl
```
*Note: Ensure your environment variables are configured for the target PDKs (Sky130 / Nangate45) prior to running the synthesis scripts.*
