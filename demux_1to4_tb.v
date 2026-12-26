module demux_1to4_tb;

reg D, S0, S1;

wire Y0, Y1, Y2, Y3;

demux_1to4 uut(
.D(D),
.S0(S0),
.S1(S1),
.Y0(Y0),
.Y1(Y1),
.Y2(Y2),
.Y3(Y3)

);


initial begin 

    $dumpfile("demux_1to4_tb.vcd");
    $dumpvars(0, demux_1to4_tb);

    $monitor("D=%b S0=%b S1=%b Y0=%b Y1=%b Y2=%b Y3=%b", D, S0, S1, Y0, Y1, Y2, Y3);

    D=0; S0=0; S1=0; #10;
    D=0; S0=0; S1=1; #10;
    D=0; S0=1; S1=0; #10;
    D=0; S0=1; S1=1; #10;


    D=1; S0=0; S1=0; #10;
    D=1; S0=0; S1=1; #10;
    D=1; S0=1; S1=0; #10;
    D=1; S0=1; S1=1; #10;

    $finish;



end

endmodule