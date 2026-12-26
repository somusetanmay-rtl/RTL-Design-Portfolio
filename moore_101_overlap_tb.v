module moore_101_overlap_tb;

reg clk;
reg reset;
reg x;

wire z;

moore_101_overlap uut(
.clk(clk),
.reset(reset),
.x(x),
.z(z)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("moore_101_overlap_tb.vcd");
    $dumpvars(0,moore_101_overlap_tb);


   $monitor("Time=%0t | Reset=%b | x=%b | State=%b | Z=%b",$time,reset,uut.state,x,z);
   
  



    clk = 0;
    reset = 1;
    x = 0;

    #10;
    reset = 0;

    #10; x = 1;
    #10; x = 0;
    #10; x = 1;
    #10; x = 0;
    #10; x = 1;

    #20;

    $finish;

end

endmodule



