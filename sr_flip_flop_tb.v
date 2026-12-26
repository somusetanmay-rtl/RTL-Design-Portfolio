module sr_flip_flop_tb;

reg S, R, CLK;
wire Q;

sr_flip_flop uut(

.S(S),
.R(R),
.CLK(CLK),
.Q(Q)
    
);

initial begin 

    CLK = 0;
    forever #5 CLK = ~CLK;

end

initial begin

    $dumpfile("sr_flip_flop_tb.vcd");
    $dumpvars(0,sr_flip_flop_tb);

    S = 0; R = 1;
    #10;

    S = 0; R = 0;
    #10;

    S = 1; R = 0;
    #10;


    S = 0; R =0;
    #10;

    S = 0; R = 1;
    #10;

    $finish;

end

initial begin

    $monitor("Time=%0t | CLK=%b | S=%b | R=%b | Q=%b", $time, CLK, S, R, Q);

end

endmodule

