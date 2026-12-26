module traffic_light_fsm_tb;

reg clk;
reg reset;

wire [2:0] light;

traffic_light_fsm uut(

.clk(clk),
.reset(reset),
.light(light)

);


always #5 clk = ~clk;

initial begin 

    $dumpfile("traffic_light_fsm_tb.vcd");
    $dumpvars(0,traffic_light_fsm_tb);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;


    #100;

    $finish;

end

endmodule

