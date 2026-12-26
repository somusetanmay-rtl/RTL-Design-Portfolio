module half_subtractor_tb;

reg A, B;
wire Difference, Borrow;


half_subtractor uut (
    .A(A),
    .B(B),
    .Difference(Difference),
    .Borrow(Borrow)
);


initial begin

    $dumpfile("half_subtractor_tb.vcd");
    $dumpvars(0,half_subtractor_tb);



    A = 0; B = 0;
    #10;
    $display("A=%b B=%b Difference=%b Borrow=%b", A, B, Difference, Borrow);

    A = 0; B = 1;
    #10;
    $display("A=%b B=%b Difference=%b Borrow=%b", A, B, Difference, Borrow);

    A = 1; B = 0;
    #10;
    $display("A=%b B=%b Difference=%b Borrow=%b", A, B, Difference, Borrow);

    A = 1; B = 1;
    #10;
    $display("A=%b B=%b Difference=%b Borrow=%b", A, B, Difference, Borrow);

    $finish;

end

endmodule

