// Specify the time unit and precision for simulation.
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: (left blank - replace with your organisation if needed)
// Engineer: (your name or team)
// 
// Create Date: 05.02.2026 20:50:38  // when this file was generated
// Design Name: (the design being tested)
// Module Name: traffic_light_fsm_tb      // the name of this testbench module
// Project Name: (project identifier)
// Target Devices: (FPGA/ASIC target info)
// Tool Versions: (which synthesis/simulation tools were used)
// Description:                            
//   This file is a simple testbench for the traffic_light_top module.
//   It generates clock and reset signals and observes the output lights.
// 
// Dependencies:                           
//   None besides the DUT (device under test) module itself.
// 
// Revision:
// Revision 0.01 - File Created           // initial version of the testbench
// Additional Comments:
//   Add stimulus or checks as required for verification.
// 
//////////////////////////////////////////////////////////////////////////////////

// start of the testbench module definition
module traffic_light_tb;

    // declare signals used in the testbench
    reg clk;                    // clock signal driven by the testbench
    reg rst;                    // active‑high synchronous reset signal
    reg pedestrian_request;     // pedestrian crossing request signal
    // output wires to observe the DUT's light outputs
    wire red;
    wire yellow;
    wire green;
    wire pedestrian_signal;     // pedestrian walk signal

    // instantiate the device under test (DUT)
    traffic_light_top dut(
        .clk(clk),                   // connect testbench clk to DUT clk port
        .rst(rst),                   // connect the reset signal
        .pedestrian_request(pedestrian_request), // pedestrian request from testbench
        .red(red),                   // monitor red light output
        .yellow(yellow),             // monitor yellow light output
        .green(green),               // monitor green light output
        .pedestrian_signal(pedestrian_signal)    // monitor pedestrian walk signal
    );

    // generate a free-running 10 ns period clock (50 MHz)
    initial begin
        clk = 0;                   // start clock low
        forever #5 clk = ~clk;     // toggle clock every 5 ns
    end

    // apply reset pulse and terminate simulation
    initial begin
        rst = 1;                  // assert reset at time 0
        pedestrian_request = 0;   // no pedestrian request initially
        #20 rst = 0;              // deassert reset after 20 ns
        #100 pedestrian_request = 1;  // pedestrian requests crossing at 100 ns
        #50 pedestrian_request = 0;   // pedestrian request ends at 150 ns
        #1000 $finish;             // end simulation after additional 1000 ns (total 1150 ns)
    end
    
    // optional: display state and signal changes for debugging
    initial begin
        $monitor("Time=%0t | clk=%b | rst=%b | red=%b | yellow=%b | green=%b | ped_req=%b | ped_signal=%b",
                 $time, clk, rst, red, yellow, green, pedestrian_request, pedestrian_signal);
    end
endmodule
