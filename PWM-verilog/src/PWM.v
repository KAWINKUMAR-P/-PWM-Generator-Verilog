`timescale 1ns / 1ps

module PWM(
    input clk,
    input rst,
    input [1:0] switch,
    output led,
    output PWM_out
);

reg [20:0] counter = 0;
reg [20:0] duty;

// Counter logic for 50Hz (20ms) frequency
always @(posedge clk) begin
    if (rst || counter == 2000000 - 1)
        counter <= 0;
    else
        counter <= counter + 1;
end

// Duty cycle decoder based on switch inputs
always @(*) begin
    case(switch)
        2'b00: duty = 2000000;    // 100% duty cycle
        2'b01: duty = 1500000;    // 75% duty cycle
        2'b10: duty = 1000000;    // 50% duty cycle
        2'b11: duty = 500000;     // 25% duty cycle
        default: duty = 2000000;
    endcase
end

// PWM generation
assign PWM_out = (counter < duty) ? 1'b1 : 1'b0;

// LED output
assign led = PWM_out;

endmodule