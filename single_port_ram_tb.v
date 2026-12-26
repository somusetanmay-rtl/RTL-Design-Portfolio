module single_port_ram_tb;

reg clk;
reg we;
reg [2:0] addr;
reg [7:0] data_in;

wire [7:0] data_out;

single_port_ram uut(
.clk(clk),
.we(we),
.addr(addr),
.data_in(data_in),
.data_out(data_out)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("single_port_ram_tb.vcd");
    $dumpvars(0,single_port_ram_tb);

    clk = 0;
    we = 0;
    addr = 0;
    data_in = 0;

    @(negedge clk);
     we = 1;
     addr = 0;
     data_in = 25;

     @(negedge clk);
     addr = 1;
     data_in = 50;

     @(negedge clk);
     addr = 2;
     data_in = 75;
    


     @(negedge clk);
     we = 0;
     addr = 0;

     @(negedge clk);
     addr = 1;

     @(negedge clk);
     addr = 2;
     
     @(negedge clk);
     addr = 3;
     
     #10;
     $finish;

end


initial begin
    $monitor("Time=%0t | WE=%b | ADDR=%d | DATA_IN=%d | DATA_OUT=%d",
             $time, we, addr, data_in, data_out);
end


endmodule 




