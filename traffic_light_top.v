`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.03.2026 14:33:28
// Design Name: 
// Module Name: traffic_light_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module traffic_light_top(
 input clk,
    input rst,
    input pedestrian_request,

    output red,
    output yellow,
    output green,
    output pedestrian_signal
    );

    // internal connections between modules
wire timer_enable;
wire timer_done;

// Instantiate FSM
traffic_light_fsm fsm_inst (
    .clk(clk),
    .rst(rst),
    .pedestrian_request(pedestrian_request),
    .timer_done(timer_done),

    .red(red),
    .yellow(yellow),
    .green(green),
    .pedestrian_signal(pedestrian_signal),
    .timer_enable(timer_enable)
);

// Instantiate Timer
timer #(.COUNT_MAX(10)) timer_inst (
    .clk(clk),
    .rst(rst),
    .enable(timer_enable),
    .timer_done(timer_done)
);
endmodule
