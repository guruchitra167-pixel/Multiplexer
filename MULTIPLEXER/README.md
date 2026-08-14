# 4:1 Multiplexer Using Verilog HDL

## 1. Project Title

4:1 Multiplexer Design and Simulation Using Verilog HDL

## 2. Introduction

A Multiplexer (MUX) is a combinational digital circuit that selects
one input from multiple inputs and sends the selected input to a
single output.

A 4:1 Multiplexer has:

- 4 data inputs
- 2 select inputs
- 1 output

The select lines determine which input is connected to the output.

## 3. Objective

The objectives of this project are:

- To design a 4:1 Multiplexer using Verilog HDL.
- To understand the working of selection lines.
- To create a Verilog testbench.
- To test all possible select combinations.
- To simulate and verify the output waveform.

## 4. Inputs and Outputs

### Data Inputs

- I0
- I1
- I2
- I3

### Select Inputs

- S1
- S0

### Output

- Y

## 5. Truth Table

| S1 | S0 | Selected Input | Y |
|----|----|----------------|---|
| 0  | 0  | I0             | I0 |
| 0  | 1  | I1             | I1 |
| 1  | 0  | I2             | I2 |
| 1  | 1  | I3             | I3 |

## 6. Logic Equation

The output equation is:

Y = (~S1 & ~S0 & I0) |
    (~S1 & S0 & I1)  |
    (S1 & ~S0 & I2)  |
    (S1 & S0 & I3)

## 7. Block Diagram

                 +----------------+
 I0 ------------>|                |
 I1 ------------>|                |
 I2 ------------>|    4:1 MUX     |----> Y
 I3 ------------>|                |
                 |                |
 S1 ------------>| Select         |
 S0 ------------>|                |
                 +----------------+

## 8. Working Principle

The multiplexer selects one of the four inputs based on the select
signals.

For example:

### S1 S0 = 00

Output:

Y = I0

### S1 S0 = 01

Output:

Y = I1

### S1 S0 = 10

Output:

Y = I2

### S1 S0 = 11

Output:

Y = I3

## 9. Project Structure

multiplexer-verilog/
│
├── README.md
│
├── src/
│   └── mux_4to1.v
│
└── testbench/
    └── tb_mux_4to1.v

## 10. Tools Required

The project can be simulated using:

- Icarus Verilog
- GTKWave
- ModelSim
- Vivado

## 11. Simulation

### Compile

    iverilog -o mux_sim src/mux_4to1.v testbench/tb_mux_4to1.v

### Run

    vvp mux_sim

### Open waveform

    gtkwave mux.vcd

## 12. Test Cases

The testbench checks all four select combinations:

### Test Case 1

S1 S0 = 00

Expected:

Y = I0

### Test Case 2

S1 S0 = 01

Expected:

Y = I1

### Test Case 3

S1 S0 = 10

Expected:

Y = I2

### Test Case 4

S1 S0 = 11

Expected:

Y = I3

## 13. Applications

Multiplexers are used in:

- Digital communication
- Data routing
- Processors
- ALUs
- Control systems
- Computer networks
- FPGA designs
- Digital signal processing

## 14. Advantages

- Simple combinational circuit.
- Reduces the number of required connections.
- Useful for data selection.
- Easy to implement using Verilog HDL.
- Can be extended to larger multiplexers.

## 15. Future Improvements

The project can be extended to:

- 8:1 Multiplexer
- 16:1 Multiplexer
- 32:1 Multiplexer
- Multi-bit Multiplexer
- Hierarchical Multiplexer

## 16. Conclusion

A 4:1 Multiplexer was successfully designed using Verilog HDL.

The multiplexer selects one of four inputs based on two select lines.
The testbench verifies all possible select combinations.

Simulation confirms that the correct input is transferred to the output.

## 17. Author

Project: 4:1 Multiplexer Using Verilog HDL

Language: Verilog HDL

Design Type: Combinational Logic

Simulation: Icarus Verilog and GTKWave