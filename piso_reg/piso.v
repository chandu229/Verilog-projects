module piso(Din,Dout,clk,reset,Din_en);
input [7:0]Din;
input clk,reset,Din_en;
output reg Dout;
reg [7:0]q;
always @(posedge clk or posedge reset)
if(reset) begin
    q<=8'b0;
    Dout<=1'b0;
end
else begin
if (Din_en)begin
    q<=Din;
end
else 
begin
    Dout<=q[0];
    q<={1'b1, q[7:1]};
end
end
endmodule

