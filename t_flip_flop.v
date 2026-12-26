module t_flip_flop(

input T,
input CLK,
output reg Q

);

always @(posedge CLK) begin

    Q <= T ^ Q;

end
endmodule


    
