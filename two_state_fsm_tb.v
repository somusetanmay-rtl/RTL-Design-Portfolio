module two_state_fsm_tb;

reg clk;
reg reset;
reg x;

wire z;

two_state_fsm uut(

.clk(clk),
.reset(reset),
.x(x),
.z(z)

);

always #5 clk = ~clk;
 
 initial begin
    $dumpfile("two_state_fsm_tb.vcd");
    $dumpvars(0,two_state_fsm_tb);

    clk = 0;
    reset =  1;
    x = 0;

    #10;
    reset = 0;

    // Test case: 1
    #10; x = 0;

    // Test case: 2
    #10; x = 1;
    
    // Test case: 3
    #10; x = 1;

    // Test case: 4
    #10; x = 0;

    #20;

    $finish;

 end
   

 initial begin

    $monitor("Time=%0t | Reset=%b | clk=%b | X=%b | Z=%b", $time,reset,clk,x,z);

 end

endmodule




    

    



