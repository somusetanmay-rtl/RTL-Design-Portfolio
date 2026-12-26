module sync_up_down_counter_4bit(

input clk,
input reset,

input UP_DOWN,

output reg [3:0] Q

);


always @( posedge clk or posedge reset) begin


    if(reset)
    Q <= 4'b0000;

    else begin

        Q[0] <= ~Q[0];

        Q[1] <= Q[1] ^ ( UP_DOWN ? Q[0] : ~Q[0]);

        Q[2] <= Q[2] ^ ( UP_DOWN ? Q[1] & Q[0] : ~Q[1] & ~Q[0]);

        Q[3] <= Q[3] ^ ( UP_DOWN ? Q[2] & Q[1] & Q[0] : ~Q[2] & ~Q[1] & ~Q[0]);

    end

end

endmodule


        