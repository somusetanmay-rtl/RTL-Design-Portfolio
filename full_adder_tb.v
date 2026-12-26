
module full_adder_tb;

reg A, B, Cin;
wire sum, carry;

full_adder uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .sum(sum),
    .carry(carry)
);

initial begin


   $dumpfile("full_adder.vcd");
   $dumpvars(0, full_adder_tb);

    $display("A B Cin | Sum Carry");

    A=0; B=0; Cin=0; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    A=0; B=0; Cin=1; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    A=0; B=1; Cin=0; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    A=0; B=1; Cin=1; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    A=1; B=0; Cin=0; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    A=1; B=0; Cin=1; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    A=1; B=1; Cin=0; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    A=1; B=1; Cin=1; #10;
    $display("%b %b %b | %b %b", A,B,Cin,sum,carry);

    $finish;
end

endmodule
