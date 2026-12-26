module pipo_tb;

reg clk;
reg reset;
reg [3:0] D;

wire [3:0] Q;

pipo uut(

.clk(clk),
.reset(reset),
.D(D),
.Q(Q)
);


always #5 clk = ~clk;


initial begin 

    $dumpfile("pipo_tb.vcd");
    $dumpvars(0,pipo_tb);

    clk = 0;
    reset = 1;
    D = 4'b0000;

    #10;
    reset = 0;
      


    D = 4'b1011;
    #10;


    D = 4'b1101;
    #10;

    D = 4'b0110;
    #10;

    D = 4'b1111;
    #10;


    $finish;

    


end 

endmodule 







