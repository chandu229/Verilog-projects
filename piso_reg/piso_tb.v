`timescale 1ns/1ps

module piso_tb();
reg [7:0]Din;
reg clk,reset,Din_en;
wire Dout;
wire [7:0]q;
piso dut(Din,Dout,clk,reset,Din_en);
always #1 clk=~clk;
initial begin
    $dumpfile("wave.vcd");
    $dumpvars (0, piso_tb);
    reset=1;clk=0;Din_en=0;
    $monitor("Din=%b Dout=%b Din_en=%b",Din,Dout,Din_en);
    #2 reset=0;
    #4 Din_en =1;
    #4 Din=8'b10011101;
    #4 Din_en=1'b0;
    #80 $finish;
end
endmodule