
module jk_flip_flop_tb;

reg J, K, CLK;
wire Q;

jk_flip_flop uut(
    .J(J),
    .K(K),
    .CLK(CLK),
    .Q(Q)
);

initial begin
    $dumpfile("jk_flip_flop_tb.vcd");
    $dumpvars(0, jk_flip_flop_tb);

    CLK = 0;
    J = 0;
    K = 0;

    #10 J = 1; K = 0;
    #10 J = 0; K = 1;
    #10 J = 1; K = 1;
    #10 J = 1; K = 1;
    #10 J = 0; K = 0;

    #10 $finish;
end

always #5 CLK = ~CLK;

initial begin
    $monitor("Time=%0t | J=%b K=%b | CLK=%b | Q=%b",
             $time, J, K, CLK, Q);
end

endmodule
