module mod10_counter(

input clk,
input reset,

output reg [3:0] Q

);


always @(posedge clk)begin

    if(reset)

    Q <= 4'd0;

    else if( Q == 4'd9)
       Q <= 4'd0;

    else
     Q <= Q + 1'b1;


end

endmodule

