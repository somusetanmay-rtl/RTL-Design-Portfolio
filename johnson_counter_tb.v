
module johnson_counter_tb;

reg clk;
reg reset;

wire [3:0] Q;

johnson_counter uut(
    .clk(clk),
    .reset(reset),
    .Q(Q)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("johnson_counter_tb.vcd");
    $dumpvars(0, johnson_counter_tb);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #90;

    $finish;
end

endmodule
