module mux_4to1_tb;

reg A, B, C, D;
reg S0, S1;
wire Y;

mux_4to1 uut(

.A(A),
.B(B),
.C(C),
.D(D),
.S0(S0),
.S1(S1),
.Y(Y)

);

initial begin

    $dumpfile("mux_4to1_tb.vcd");
    $dumpvars(0,mux_4to1_tb);

    A = 0; B = 0; C = 0; D = 0; 
    S0 = 0; S1 = 0; #10;
    $display("A=%b B=%b C=%b D=%b S0=%b S1=%b Y=%b", A, B, C, D, S0, S1, Y);


    A = 1; B = 0; C = 0; D = 0; 
    S0 = 0; S1 = 0; #10;
    $display("A=%b B=%b C=%b D=%b S0=%b S1=%b Y=%b", A, B, C, D, S0, S1, Y);


    A = 0; B = 1; C = 0; D = 0; 
    S0 = 0; S1 = 1; #10;
    $display("A=%b B=%b C=%b D=%b S0=%b S1=%b Y=%b", A, B, C, D, S0, S1, Y);

    A = 0; B = 0; C = 1; D = 0; 
    S0 = 1; S1 = 0; #10;
    $display("A=%b B=%b C=%b D=%b S0=%b S1=%b Y=%b", A, B, C, D, S0, S1, Y);



    A = 0; B = 0; C = 0; D = 1; 
    S0 = 1; S1 = 1; #10;
    $display("A=%b B=%b C=%b D=%b S0=%b S1=%b Y=%b", A, B, C, D, S0, S1, Y);


    $finish;


end

endmodule
