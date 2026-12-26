module left_shift_register(
 input clk,
 input reset,
 input Serial_In,
 output reg [3:0] Q


);


always @(posedge clk or posedge reset) begin
   
   if(reset)
    
    Q <= 4'b0000;
    
    else
     Q <= {Q[2:0],Serial_In};


end

endmodule

