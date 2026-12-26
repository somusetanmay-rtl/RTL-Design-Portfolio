module sipo_tb;

reg clk;
reg reset;
reg Serial_In;

wire [3:0]Q;


sipo uut(
.clk(clk),
.reset(reset),
.Serial_In(Serial_In),
.Q(Q)

);


always #5 clk = ~clk;


initial begin

    $dumpfile("sipo_tb.vcd");
    $dumpvars(0,sipo_tb);

   clk = 0;
   reset = 1;
   Serial_In = 0;

   #12 reset = 0;



   @(negedge clk);
   Serial_In = 1;


   @(negedge clk);
   Serial_In = 0;

   @(negedge clk);
   Serial_In = 1;

   @(negedge clk);
   Serial_In = 1;



   #10;
   $finish;


end


initial begin
    $monitor("Time=%0t | Reset=%b | Serial_In=%b | Q=%b",
             $time, reset, Serial_In, Q);
end

endmodule





