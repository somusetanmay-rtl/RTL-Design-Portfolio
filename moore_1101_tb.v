module moore_1101_tb;

reg clk;
reg reset;
reg x;
wire z;

moore_1101 uut(

.clk(clk),
.reset(reset),
.x(x),
.z(z)
);

always #5  clk = ~clk;

initial begin

    $dumpfile("moore_1101_tb.vcd");
    $dumpvars(0,moore_1101_tb);


    clk = 0;
    reset = 1;
    x = 0;

    #10;
    reset = 0;
// sequence 
    #10; x = 1;
    #10; x = 1;
    #10; x = 0;
    #10; x = 1;

// overlaping sequence
  
    #10; x = 1;
    #10; x = 0;
    #10; x = 1;

    #20;

    $finish;

end

    initial begin
        $monitor("Time=%0t | X=%b | State=%b |Next_state=%b | Z=%b",$time , x,uut.state,uut.next_state,z);

    end


endmodule




    



