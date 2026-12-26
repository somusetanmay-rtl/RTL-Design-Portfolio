module sync_counter_4bit_tb;

reg clk;
reg reset;

wire [3:0] Q;

sync_counter_4bit uut(

.clk(clk),
.reset(reset),
.Q(Q)

);


always #5 clk = ~clk;

initial begin

    $dumpfile("sync_counter_4bit_tb.vcd");
    $dumpvars(0,sync_counter_4bit_tb);


    $monitor("Time=%0t | Reset=%b | Q=%b",$time, reset, Q);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #170;

    $finish;

end

endmodule



