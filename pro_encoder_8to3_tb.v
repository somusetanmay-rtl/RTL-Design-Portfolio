module pro_encoder_8to3_tb;

reg [7:0] D;
wire [2:0] Y;
wire valid;

pro_encoder_8to3 uut (

.D(D),
.Y(Y),
.valid(valid)

);

initial begin 
    D = 8'b00000001;
    #10;
    $display("D=%b | Y=%b | valid=%b", D, Y, valid);

    D = 8'b00000010;
    #10;
    $display("D=%b | Y=%b | valid=%b", D, Y, valid);

    D = 8'b00000100;
    #10;
    $display("D=%b | Y=%b | valid=%b", D, Y, valid);

    D = 8'b00001000;
    #10;
    $display("D=%b | Y=%b | valid=%b", D, Y, valid);

    D = 8'b00110110;
    #10;
    $display("D=%b | Y=%b | valid=%b", D, Y, valid);

    D = 8'b11000101;
    #10;
    $display("D=%b | Y=%b | valid=%b", D, Y, valid);

    D = 8'b10000000;
    #10;
    $display("D=%b | Y=%b | valid=%b", D, Y, valid);


    $finish;

end

endmodule



