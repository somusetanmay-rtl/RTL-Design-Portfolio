module sync_up_down_counter_4bit_tb;

reg clk;
reg reset;
reg UP_DOWN;
wire [3:0] Q;



sync_up_down_counter_4bit uut(

.clk(clk),
.reset(reset),
.Q(Q),
.UP_DOWN(UP_DOWN)
);


always #5 clk = ~clk;

initial begin

    $dumpfile("sync_up_down_counter_4bit_tb.vcd");
    $dumpvars(0,sync_up_down_counter_4bit_tb);


    clk = 0;
    reset = 1;
    UP_DOWN = 0;


    #10;
    reset = 0;
    
     #80;

     UP_DOWN = 1;
     #80;


     UP_DOWN = 0;
     #40;


    $finish;

end


endmodule




