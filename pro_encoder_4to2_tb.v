module pro_encoder_4to2_tb;

reg [3:0] D;
wire [1:0] Y;
wire valid;


pro_encoder_4to2 uut(
 
 .D(D),
 .Y(Y),
 .valid(valid)

);

initial begin 

    $dumpfile("pro_encoder_4to2_tb.vcd");
    $dumpvars(0,pro_encoder_4to2_tb);


    D = 4'b0000;
    #10;
    $display("D=%b | Y=%b | valid=%b", D,Y,valid);

    D = 4'b0001;
    #10;
    $display("D=%b | Y=%b | valid=%b", D,Y,valid);

    D = 4'b0010;
    #10;
    $display("D=%b | Y=%b | valid=%b", D,Y,valid);

    D = 4'b0100;
    #10;
    $display("D=%b | Y=%b | valid=%b", D,Y,valid);

    D = 4'b1000;
    #10;
    $display("D=%b | Y=%b | valid=%b", D,Y,valid);

    D = 4'b0111;
    #10;
    $display("D=%b | Y=%b | valid=%b", D,Y,valid);

    D = 4'b1101;
    #10;
    $display("D=%b | Y=%b | valid=%b", D,Y,valid);


    $finish;


end 

endmodule












