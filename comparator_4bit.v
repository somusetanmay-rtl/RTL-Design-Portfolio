module comparator_4bit(

input [3:0] A,
input [3:0] B,
output reg A_GT_B,
output reg A_LT_B,
output reg A_EQ_B

);

always @(*) begin
    
if (A > B) begin
    A_GT_B = 1'b1;
    A_LT_B = 1'b0;
    A_EQ_B = 1'b0;

end

else if (A < B) begin
    A_GT_B = 1'b0;
    A_LT_B = 1'b1;
    A_EQ_B = 1'b0;

end

else begin
    A_GT_B = 1'b0;
    A_LT_B = 1'b0;
    A_EQ_B = 1'b1;

end

end 


endmodule






