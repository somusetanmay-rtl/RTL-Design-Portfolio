module moore_101_tb;

reg clk;
reg reset;
reg x;

wire z;

moore_101 uut(
.clk(clk),
.reset(reset),
.x(x),
.z(z)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("moore_101_tb.vcd");
    $dumpvars(0,moore_101_tb);

    clk = 0;
    reset = 1;
    x = 0;

    #10;
    reset = 0;
     
//input sequence

    #10; x = 1;
    #10; x = 0;
    #10; x = 1;

// addtional overlaping sequence
   #10; x = 0;
   #10; x = 1;

   #20; 
   $finish;

end

initial begin
    $monitor("Time=%0t | X=%b | State=%b | Z=%b",$time , x, uut.state, z);

end

endmodule


