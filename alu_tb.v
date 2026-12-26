module alu_tb;

reg [3:0] A;
reg [3:0] B;
reg [1:0] opcode;
wire [4:0] Y;


alu uut(
.A(A),
.B(B),
.opcode(opcode),
.Y(Y)

);


initial begin

    $dumpfile("alu_tb.vcd");
    $dumpvars(0,alu_tb);
    

    A = 4'b0101;
    B = 4'b0011;
    opcode = 2'b00;
    #10;
    $display("ADD: A=%b B=%b Y=%b", A, B, Y);

    A = 4'b0101;
    B = 4'b0011;
    opcode = 2'b01;
    #10;
    $display("SUB: A=%b B=%b Y=%b", A, B, Y);

    A = 4'b0101;
    B = 4'b0011;
    opcode = 2'b10;
    #10;
    $display("AND: A=%b B=%b Y=%b", A, B, Y);

    A = 4'b0101;
    B = 4'b0011;
    opcode = 2'b00;
    #10;
    $display("OR: A=%b B=%b Y=%b", A, B, Y);


    $finish;



end


endmodule








