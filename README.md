# RV32I Single-Cycle Processor

A 32-bit RISC-V RV32I single-cycle processor implemented in Verilog HDL and simulated using Xilinx Vivado.

## Features

* 32-bit single-cycle datapath
* Program counter
* Instruction memory
* Register file
* Immediate generator
* Main control unit
* ALU control unit
* Arithmetic Logic Unit
* Data memory
* Branch logic
* Verilog testbench

## Supported Instructions

Update this list according to your processor:

* R-Type: `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`
* I-Type: `ADDI`, `LW`
* S-Type: `SW`
* B-Type: `BEQ`

## Project Structure

```text
rv32i-single-cycle-processor/
├── src/        # Verilog design files
├── tb/         # Testbench files
├── docs/       # RTL diagram and simulation images
├── README.md

```

## RTL Block Diagram

![RTL Block Diagram](docs/block_diagram.png)

[View RTL Block Diagram as PDF](docs/block_diagram.pdf)

## Simulation Waveforms

### Waveform 1

![Simulation Waveform 1](docs/simulation_waveform1.png)

### Waveform 2

![Simulation Waveform 2](docs/simulation_waveform2.png)

### Waveform 3

![Simulation Waveform 3](docs/simulation_waveform3.png)

## Assembly Test Program

The processor was tested using the following RISC-V assembly program. It stores five values in data memory and then calculates their sum using a loop.

```assembly
addi x5,  x0, 0          # x5 = base address 0

addi x6,  x0, 25         # Store 25 at address 0
sw   x6,  0(x5)

addi x6,  x0, 12         # Store 12 at address 4
sw   x6,  4(x5)

addi x6,  x0, 48         # Store 48 at address 8
sw   x6,  8(x5)

addi x6,  x0, 7          # Store 7 at address 12
sw   x6, 12(x5)

addi x6,  x0, 31         # Store 31 at address 16
sw   x6, 16(x5)

addi x7,  x0, 0          # Sum = 0
addi x28, x0, 0          # Loop index = 0
addi x29, x0, 5          # Number of elements = 5

loop:
beq  x28, x29, end       # Exit when index == 5
slli x30, x28, 2         # Byte offset = index × 4
add  x31, x5, x30        # Address of current element
lw   x6,  0(x31)         # Load current element
add  x7,  x7, x6         # Add value to sum
addi x28, x28, 1         # Increment index
beq  x0,  x0, loop       # Unconditional branch

end:
beq  x0,  x0, end        # Infinite loop / program stop
```

### Test Data

```text
Memory values: 25, 12, 48, 7, 31
```

### Expected Result

```text
25 + 12 + 48 + 7 + 31 = 123
```

After the program finishes:

```text
x7 = 123
```

## How to Simulate in Vivado

1. Create or open a Vivado project.
2. Add all Verilog design files from the `src` folder.
3. Add the testbench from the `tb` folder as a simulation source.
4. Set the processor top module as the design top.
5. Set the testbench as the simulation top.
6. Select **Run Simulation → Run Behavioral Simulation**.
7. Check the program counter, instruction, ALU output, memory output, and register values.

## Tools Used

* Verilog HDL
* Xilinx Vivado
* Git
* GitHub

## Author

**Salman khan**

