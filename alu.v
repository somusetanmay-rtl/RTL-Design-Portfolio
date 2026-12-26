module alu(
 
 input [3:0] A,
 input [3:0] B,
 input [1:0] opcode,
 output reg [4:0] Y

);

always @(*) begin
 
 case(opcode)

 2'b00: Y = {1'b0,A} + {1'b0,B};

 2'b01: Y = {1'b0,A} - {1'b0,B};

 2'b10: Y = {1'b0,(A&B)};
  
 2'b11: Y = {1'b0,(A|B)};

 default: Y = 5'b00000;

 endcase



end

endmodule

