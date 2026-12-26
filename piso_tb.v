module piso_tb;

reg clk;
reg reset;
reg load;
reg [3:0] D;

wire Serial_Out;


piso uut(

.clk(clk),
.reset(reset),
.load(load),
.D(D),
.Serial_Out(Serial_Out)
);

always #5 clk = ~clk;


initial begin

    $dumpfile("piso_tb.vcd");
    $dumpvars(0,piso_tb);

    clk = 0;
    reset = 1;
    load = 0;
    D = 4'b0000;

    #10;
    reset = 0;


    @(negedge clk);
    load = 1;
    D = 4'b1011;

    @(negedge clk);
    load = 0;


    repeat(4) @(negedge clk);

    #2;
    $finish;

end

  initial begin

    $monitor("Time=%0t | Reset=%b | Load=%b | D=%b | Q=%b | Serial_Out=%b",
             $time, reset, load, D, uut.Q, Serial_Out);

end



endmodule








