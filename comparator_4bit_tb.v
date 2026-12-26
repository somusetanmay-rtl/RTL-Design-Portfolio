module comparator_4bit_tb;


reg [3:0] A;
reg [3:0] B;
wire A_GT_B, A_LT_B, A_EQ_B;


comparator_4bit uut (

.A(A),
.B(B),
.A_GT_B(A_GT_B),
.A_LT_B(A_LT_B),
.A_EQ_B(A_EQ_B)

);

initial begin

    $dumpfile("comparator_4bit_tb.vcd");
    $dumpvars(0,comparator_4bit_tb);



  A = 4'b1010; B = 4'b0110; #10;
  $display("A=%b B=%b | GT=%b  LT=%b EQ=%b", A, B, A_GT_B, A_LT_B, A_EQ_B );

  A = 4'b0101; B = 4'b0110; #10;
  $display("A=%b B=%b | GT=%b  LT=%b EQ=%b", A, B, A_GT_B, A_LT_B, A_EQ_B );

  A = 4'b1010; B = 4'b1010; #10;
  $display("A=%b B=%b | GT=%b  LT=%b EQ=%b", A, B, A_GT_B, A_LT_B, A_EQ_B );

   A = 4'b1100; B = 4'b1011; #10;
  $display("A=%b B=%b | GT=%b  LT=%b EQ=%b", A, B, A_GT_B, A_LT_B, A_EQ_B );

  $finish;

end

endmodule



  

  

  



  

