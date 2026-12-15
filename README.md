# Stuck-at Fault Modelling Using Verilog

## Overview

This project implements **stuck-at fault modelling and simulation** for combinational logic circuits using Verilog HDL.

The design demonstrates how manufacturing defects in digital circuits can be represented through fault injection. Stuck-at-0 (SA0) and Stuck-at-1 (SA1) faults are modelled at the input and output nodes of combinational circuits.

Three combinational circuit configurations are implemented and verified using dedicated Verilog testbenches.

## Objectives

- Understand the concept of stuck-at fault modelling in digital circuits.
- Implement fault injection mechanisms using Verilog HDL.
- Simulate SA0 and SA1 faults at different circuit nodes.
- Compare faulty circuit outputs against their fault-free responses.
- Study fault behaviour across combinational circuits of varying input sizes.

## Design Architecture

The repository contains three combinational circuit implementations:

| Module | Logic Function | Inputs |
|---|---|---|
| `comb2` | AND | 2 |
| `comb3` | AND-OR | 3 |
| `comb4` | Two-level AND-OR | 4 |

Each design incorporates fault-control signals to force selected input or output nodes to logic 0 or logic 1.

### Fault Models

Two fundamental fault models are considered:

- **Stuck-at-0 (SA0):** A selected node is forced permanently to logic 0.
- **Stuck-at-1 (SA1):** A selected node is forced permanently to logic 1.

Fault injection is controlled through the `sel` signal, with separate control bits assigned to the respective circuit nodes.

## Repository Structure

```text
FAULT-MODELLING/
│
├── comb2.v       # 2-input combinational circuit
├── comb3.v       # 3-input combinational circuit
├── comb4.v       # 4-input combinational circuit
│
├── tb_comb2.v    # Testbench for comb2
├── tb_comb3.v    # Testbench for comb3
└── tb_comb4.v    # Testbench for comb4
```

## Verification Methodology

Each testbench follows these steps:

1. **Fault-free simulation:** The circuit is evaluated under normal operating conditions.
2. **Reference generation:** The ideal output responses are stored for all possible input combinations.
3. **Fault injection:** SA0 and SA1 faults are introduced at individual input and output nodes.
4. **Output comparison:** The faulty outputs are compared against the previously stored reference responses.
5. **Simulation observation:** Mismatching responses are identified in the simulation output.

The testbenches exhaustively iterate through the input combinations for each implemented circuit.

## Simulation

The designs can be simulated using tools such as Icarus Verilog or ModelSim.

### Using Icarus Verilog

**2-input circuit:**
```bash
iverilog -g2012 -o sim2 comb2.v tb_comb2.v
vvp sim2
```

**3-input circuit:**
```bash
iverilog -g2012 -o sim3 comb3.v tb_comb3.v
vvp sim3
```

**4-input circuit:**
```bash
iverilog -g2012 -o sim4 comb4.v tb_comb4.v
vvp sim4
```

## Tools and Technologies

- **HDL:** Verilog
- **Simulation:** Icarus Verilog / ModelSim
- **Concepts:** Digital Logic Design, Fault Modelling, Stuck-at Faults, Functional Verification

## Key Learning Outcomes

- Practical understanding of fault injection in digital circuits.
- Implementation of stuck-at fault models at gate-level signal nodes.
- Development of Verilog testbenches for exhaustive input testing.
- Comparison of fault-free and faulty circuit behaviour.

## Future Improvements

- Implement automatic fault detection and reporting.
- Calculate fault coverage for each circuit.
- Extend the framework to larger combinational circuits.
- Explore additional fault models and test pattern generation.

---

**Note:** This project is intended as an educational implementation of stuck-at fault modelling and simulation in digital circuits.
