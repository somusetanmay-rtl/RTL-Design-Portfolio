module register_4bit_tb;

reg clk;
reg reset;
reg [3:0] D;
wire [3:0] Q;



register_4bit uut(

.clk(clk),
.reset(reset),
.D(D),
.Q(Q)

);

always #5 clk = ~clk;

initial begin 

    $dumpfile("register_4bit_tb.vcd");
    $dumpvars(0,register_4bit_tb);

    clk = 0;
    reset = 1;
    D = 4'b0000;

    #10;
    reset = 0;

    D = 4'b1010;
    #10;

    D = 4'b1100;
    #10;

    D = 4'b0110;
    #10;

    reset = 1;
    #5;
     
    reset = 0;
    D = 4'b1111;
    #10;

    $finish;


end

endmodule

