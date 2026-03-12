# Traffic Light Controller (Verilog RTL)

This project implements a **Traffic Light Controller** using Verilog RTL and a Moore Finite State Machine.

## Features
- Moore FSM based traffic control
- Pedestrian crossing request support
- Timer-based state transitions
- Modular RTL design

## Architecture

Testbench
   ↓
traffic_light_top
   ├── traffic_light_fsm
   └── timer

## FSM States

| State | Description |
|------|-------------|
| RED | Vehicles stop, pedestrians walk |
| GREEN | Vehicles move |
| YELLOW | Transition state |
| PED_GREEN | Pedestrian crossing |

## Tools Used

- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation

## Simulation

Clock period: 10 ns  
Timer: COUNT_MAX = 10

State flow:

RED → GREEN → YELLOW → RED

If pedestrian request occurs:

GREEN → YELLOW → PED_GREEN → RED
