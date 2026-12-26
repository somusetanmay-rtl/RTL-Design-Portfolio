module mod10_counter_tb;

reg clk;
reg reset;

wire [3:0] Q;


mod10_counter uut(
.clk(clk),
.reset(reset),
.Q(Q)

);


always #5 clk = ~clk;

initial begin


    $dumpfile("mod10_counter_tb.vcd");
    $dumpvars(0,mod10_counter_tb);


    clk = 0;
    reset = 1;

    #130;
    reset = 0;
     
    $finish;

end

endmodule


