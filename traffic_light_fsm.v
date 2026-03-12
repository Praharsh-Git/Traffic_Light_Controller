`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.02.2026 19:48:05
// Design Name: 
// Module Name: traffic_light_fsm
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


module traffic_light_fsm(
    input wire clk,
    input wire rst,
    input wire pedestrian_request,
    input wire timer_done,

    output reg red,
    output reg yellow,
    output reg green,
    output reg pedestrian_signal,
    output reg timer_enable
    );

//state encoding
localparam S_RED = 2'b00, // Red Green for pedestrians
           S_GREEN = 2'b01, // Green for vehicles
           S_YELLOW = 2'b10, // Yellow for vehicles
           S_PED_GREEN = 2'b11; // Red for vehicles, Green for pedestrians

reg [1:0] state, next_state;

//State register
always@(posedge clk or posedge rst) begin
    if (rst)
        state <= S_RED;
    else
        state <= next_state;
end

//Next state logic (combinational)
always@(*) begin
    next_state  = state; // default to hold state
    case(state)
        S_RED: begin
            if (timer_done)
                next_state = S_GREEN;
        end
        S_GREEN: begin
            if (timer_done || pedestrian_request) 
                    next_state = S_YELLOW;
            end
        
        S_YELLOW: begin
            if (timer_done)begin
                if (pedestrian_request)
                    next_state = S_PED_GREEN;
                else
                    next_state = S_RED;
            end
        end
        S_PED_GREEN: begin
            if (timer_done)
                next_state = S_RED;
        end
    endcase
end    
//Output logic (combinational)
always@(*) begin    
    //default outputs
    red = 0;
    yellow = 0;
    green = 0;
    pedestrian_signal = 0;
    timer_enable = 0;  // enable timer in active states
    
    
    

    case(state)
        S_RED: begin
            red = 1;
            pedestrian_signal = 1; // Pedestrians can cross
            timer_enable = 1;      // start timer in RED state
        end
        S_GREEN: begin
            green = 1;
            timer_enable = 1;      // start timer in GREEN state
        end
        S_YELLOW: begin
            yellow = 1;
            timer_enable = 1;      // start timer in YELLOW state
        end
        S_PED_GREEN: begin
            red = 1;
            pedestrian_signal = 1; // Pedestrians can cross
            timer_enable = 1;      // start timer in PED_GREEN state
        end
        default: begin
            red = 1;
            pedestrian_signal = 1;
            timer_enable = 1;
        end
    endcase 
end         
endmodule
