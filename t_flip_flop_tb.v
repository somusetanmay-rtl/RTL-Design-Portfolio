module t_flip_flop_tb;

reg T,CLK;
wire Q;


t_flip_flop uut(

.T(T),
.CLK(CLK),
.Q(Q)
    
);

initial begin 

    CLK = 0;
    forever #5 CLK = ~CLK;
    
end



initial begin

    $dumpfile("t_flip_flop_tb.vcd");
    $dumpvars(0,t_flip_flop_tb);


    T = 0;
    #10;

    T = 1;
    #10;

    T = 0;
    #10;

    T = 1;
    #10;

    T = 1;
    #10;


    $finish;

end 

endmodule

