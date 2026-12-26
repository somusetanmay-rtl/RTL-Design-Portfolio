module rom_4x8(
input [1:0] address,
output reg [7:0] data_out

);

reg [7:0] mem [0:3];

initial begin 
mem[0] = 8'd10;    
mem[1] = 8'd20;    
mem[2] = 8'd30;    
mem[3] = 8'd40;   

end

always @(*) begin
    data_out = mem[address];
end
endmodule

