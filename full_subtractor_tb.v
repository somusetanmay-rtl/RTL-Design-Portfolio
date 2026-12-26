
module full_subtractor_tb;

reg A, B, Bin;
wire Difference, Bout;

full_subtractor uut (
    .A(A),
    .B(B),
    .Bin(Bin),
    .Difference(Difference),
    .Bout(Bout)
);

initial begin

    $dumpfile("full_subtractor.vcd");
    $dumpvars(0, full_subtractor_tb);

    A=0; B=0; Bin=0; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    A=0; B=0; Bin=1; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    A=0; B=1; Bin=0; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    A=0; B=1; Bin=1; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    A=1; B=0; Bin=0; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    A=1; B=0; Bin=1; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    A=1; B=1; Bin=0; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    A=1; B=1; Bin=1; #10;
    $display("A=%b B=%b Bin=%b D=%b Bout=%b", A,B,Bin,Difference,Bout);

    $finish;
end

endmodule
