module async_counter_4bit_tb;

reg clk;
reg reset;

wire [3:0] Q;

async_counter_4bit uut(

.clk(clk),
.reset(reset),
.Q(Q)

);


always #5 clk = ~clk;


initial begin

    $dumpfile("async_counter_4bit_tb.vcd");
    $dumpvars(0,async_counter_4bit_tb);
     
     $monitor("Time=%0t | Reset=%b | Q=%b", $time, reset,Q);
     
    clk = 0;
    reset = 1;
    
    #10;
    reset = 0;
    

    #170;

    reset = 1;
    #10;
    reset = 0;
    #30;

    $finish;

end


endmodule