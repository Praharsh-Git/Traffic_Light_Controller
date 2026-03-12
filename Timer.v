`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.03.2026 14:53:57
// Design Name: 
// Module Name: Timer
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


`timescale 1ns / 1ps

module timer #(
    parameter COUNT_MAX = 10
)(
    input wire clk,
    input wire rst,
    input wire enable,
    output reg timer_done
);

reg [31:0] count;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        count <= 0;
        timer_done <= 0;
    end
    else if (enable) begin
        if (count == COUNT_MAX) begin
            count <= 0;
            timer_done <= 1;
        end
        else begin
            count <= count + 1;
            timer_done <= 0;
        end
    end
    else begin
        timer_done <= 0;
    end
end

endmodule