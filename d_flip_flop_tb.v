module d_flip_flop_tb;

reg D;
reg CLK;
wire Q;

d_flip_flop uut(

.D(D),
.CLK(CLK),
.Q(Q)

);


initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end


initial begin
$dumpfile("d_flip_flop_tb.vcd");
$dumpvars(0,d_flip_flop_tb);


    D = 0;
    #10;

    D = 1;
    #10;

    D = 0;
    #10;

    D = 1;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t | CLK=%b | D=%b | Q=%b", $time, CLK, D, Q);
end

endmodule
