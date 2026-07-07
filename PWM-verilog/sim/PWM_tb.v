`timescale 1ns / 1ps

module tb_PWM();

reg clk;
reg rst;
reg [1:0] switch;

wire led;
wire PWM_out;

PWM dut(
    .clk(clk),
    .rst(rst),
    .switch(switch),
    .led(led),
    .PWM_out(PWM_out)
);

//100 MHz Clock
always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;

    //100%
    switch = 2'b00;
    #20 rst = 0;
    #20000000;

    //75%
    switch = 2'b01;
    #20000000;

    //50%
    switch = 2'b10;
    #20000000;

    //25%
    switch = 2'b11;
    #20000000;

    $stop;

end

endmodule