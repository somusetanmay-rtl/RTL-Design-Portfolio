module left_shift_register_tb;

reg clk;
reg reset;
reg Serial_In;
wire [3:0] Q;

left_shift_register uut(

.clk(clk),
.reset(reset),
.Serial_In(Serial_In),
.Q(Q)

);


always #5 clk = ~clk;


initial begin

    $dumpfile("left_shift_register_tb.vcd");
    $dumpvars(0,left_shift_register_tb);


    clk = 0;
    reset = 1;
    Serial_In = 0;

    #10;
    reset = 0;

    Serial_In = 1;
    #10;

    Serial_In = 0;
    #10;

    Serial_In = 1;
    #10;
    
    Serial_In = 1;
    #10;

    $finish;

end 

endmodule






