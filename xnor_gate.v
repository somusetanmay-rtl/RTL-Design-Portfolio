module xnor_gate;
 reg A, B;
 wire Y;

 assign Y = ~(A ^ B);

 initial begin
        A = 0; B = 0;
        #10;
        $display("A=%b B=%b Y=%b", A, B, Y);
    
        A = 0; B = 1;
        #10;
        $display("A=%b B=%b Y=%b", A, B, Y);
    
        A = 1; B = 0;
        #10;
        $display("A=%b B=%b Y=%b", A, B, Y);
    
        A = 1; B = 1;
        #10;
        $display("A=%b B=%b Y=%b", A, B, Y);
    
        $finish;
    
    end
    endmodule

