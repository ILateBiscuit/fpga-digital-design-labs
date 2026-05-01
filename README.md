# FPGA digital design labs

University FPGA projects implemented in Intel Quartus using schematic/block diagram design.

The projects were developed as part of a digital circuit design course. They focus on basic digital logic, seven-segment display control, counters, timing logic and FPGA pin assignments.

## Projects

### Seven-segment dynamic indication

A Quartus schematic-based FPGA project for displaying a sequence of digits on seven-segment indicators.

The project includes:
- BCD to seven-segment decoder;
- counters and timing logic;
- digit/code selection logic;
- dynamic indication control;
- FPGA pin assignments;
- functional simulation.

### Button bounce counter

A Quartus schematic-based FPGA project for investigating button contact bounce.

The project includes:
- button pulse counting logic;
- 4-bit counter based on flip-flops;
- seven-segment output using the BCD decoder from the first project;
- inactivity timeout logic;
- decrement-to-zero behavior after 5 seconds of inactivity;
- LED indication;
- functional simulation.

## Tools

- Intel Quartus
- Block Diagram/Schematic File design
- FPGA pin assignments
- Functional simulation
- Seven-segment indicators