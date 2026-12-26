module mux_8to1_tb;

reg I0, I1, I2, I3;
reg I4, I5, I6, I7;
reg S0, S1, S2;
wire Y;


mux_8to1 uut(

.I0(I0),
.I1(I1),
.I2(I2),    
.I3(I3),
.I4(I4),
.I5(I5),
.I6(I6),
.I7(I7),
.S0(S0),
.S1(S1),
.S2(S2),
.Y(Y)
);



initial begin

    $dumpfile("mux_8to1_tb.vcd");
    $dumpvars(0,mux_8to1_tb);


    S2=0; S1=0; S0=0; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);

    S2=0; S1=0; S0=1; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);

    S2=0; S1=1; S0=0; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);

    S2=0; S1=1; S0=1; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);

    S2=1; S1=0; S0=0; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);

    S2=1; S1=0; S0=1; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);

    S2=1; S1=1; S0=0; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);

    S2=1; S1=1; S0=1; #10;
    $display("S2=%b S1=%b S0=%b Y=%b", S2, S1, S0, Y);


    $finish;


end

endmodule
