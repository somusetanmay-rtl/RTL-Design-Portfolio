module t_ff_tb;

reg clk;
reg reset;
reg  T;

wire Q;

t_ff uut(

.clk(clk),
.reset(reset),
.T(T),
.Q(Q)

);


always #5 clk = ~clk;

initial begin

    $dumpfile("t_ff_tb.vcd");
    $dumpvars(0,t_ff_tb);
    

    clk = 0;
    reset = 1;
    T = 0;


    #10;
    reset = 0;

     T = 1;
     #40;

     T = 0;
     #20;

     T = 1;
     #30;

    $finish;


end


initial begin
    $monitor("Time=%0t | Reset=%b | T=%b | Q=%b ", $time, reset, T, Q);

end


endmodule


