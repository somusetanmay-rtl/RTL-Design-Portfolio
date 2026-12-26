module demux_1to2_tb;

reg D,S;
wire Y0,Y1;

demux_1to2 uut(
.D(D),
.S(S),
.Y0(Y0),
.Y1(Y1)
);

initial begin  

    $dumpfile("demmux_1to2_tb.vcd");
    $dumpvars(0,demux_1to2_tb);


    $monitor("D=%b S=%b Y0=%b Y1=%b", D, S, Y0, Y1);

    D=0; S=0; #10;
    D=0; S=1; #10;
    D=1; S=0; #10;
    D=1; S=1; #10;

    $finish;


end

endmodule 