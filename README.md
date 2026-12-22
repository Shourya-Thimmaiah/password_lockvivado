# FPGA Digital Password Lock

A digital password lock designed using **SystemVerilog** and simulated and synthesised using **AMD Xilinx Vivado**.

## Project Overview

This project implements a password-based digital security system using a Finite State Machine (FSM). The system checks a 4-bit password and allows access when the correct password is entered.

If the user enters an incorrect password three times, the system enters a locked state and activates an alarm.

## Features

- 4-bit password verification
- Finite State Machine (FSM) implementation
- Password input captured using a register
- Submit pulse detection
- Maximum of three incorrect attempts
- Automatic relocking after 5 seconds
- Buzzer activation during lockout
- Reset functionality

## Password

The predefined password is:

`1011`

## FSM States

| State | Description |
|---|---|
| S0 | Idle |
| S1 | Check password |
| S2 | Unlocked |
| S3 | Locked |

## Tools Used

- SystemVerilog
- AMD Xilinx Vivado
- XSim Simulator
- Artix-7 FPGA target

## Simulation and Verification

The design was verified using a SystemVerilog testbench.

The testbench checks:

1. Correct password entry
2. Automatic relocking
3. Reset functionality
4. First incorrect attempt
5. Second incorrect attempt
6. Third incorrect attempt and alarm activation
7. Lockout state maintenance

All test cases passed in behavioral simulation.

## Synthesis Results

The design was successfully synthesised in Vivado.

The repository includes screenshots of:
- Simulation waveforms
- Testbench results
- Synthesis completion
- Resource utilisation
- Timing summary
- Synthesised schematic

## Repository Contents

- `password.sv` – Main RTL design
- `password_lock_tb.sv` – Testbench
- `01_simulation_waveform.webp` – Simulation waveform
- `02_testbench_results.png` – Testbench output
- `03_synthesis_completed.webp` – Synthesis status
- `04_resource_utilization.webp` – Resource utilisation
- `05_timing_summary.webp` – Timing analysis
- `06_synthesized_schematic.webp` – Synthesised schematic
- `07_lockout_counter_buzzer_waveform.png` – Lockout and buzzer waveform

## Future Improvements

- Keypad-based password input
- Configurable password
- Physical FPGA implementation
- Improved input debouncing

**Note:** This project was simulated and synthesised in Vivado. Physical FPGA hardware testing has not yet been performed.
