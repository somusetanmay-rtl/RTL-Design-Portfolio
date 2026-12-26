module mealy_101_detector_tb;

reg clk;
reg reset;
reg x;

wire z;

mealy_101_detector uut(

.clk(clk),
.reset(reset),
.x(x),
.z(z)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("mealy_101_detector_tb.vcd");
    $dumpvars(0,mealy_101_detector_tb);

    clk = 0;
    reset = 1;
    x = 0;


    #10;
    reset = 0;


    #10;
    x = 1;

    #10;
    x = 0;

    #10;
    x = 1;

    #20;
    $finish;

end

endmodule

