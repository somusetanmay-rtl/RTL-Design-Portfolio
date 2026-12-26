module t_ff(

input clk,
input reset,
input T,

output reg Q

);

always @( negedge clk or posedge reset ) begin

    if(reset)

    Q <= 1'b0;

    else if(T)
      Q <= ~Q;


end


endmodule 

