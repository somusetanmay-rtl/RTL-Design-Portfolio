module moore_101_overlap(

input clk,
input reset,
input x,

output reg z
);

reg [1:0] state;
reg [1:0] next_state;

parameter S0 = 2'b00,
          S1 = 2'b01,
          S2 = 2'b10,
          S3 = 2'b11;

// sequential logic

always @(posedge clk or posedge reset) begin

    if(reset)
    state <= S0;
    else
    state <= next_state;

end

// next logic

always @(*)begin

    next_state = S0;

    case(state)
     
     S0:begin
        if(x==1'b1)
         next_state = S1;
        else
         next_state = S0;
     end



     S1:begin
        if(x==1'b0)
         next_state = S2;
        else
         next_state = S1;
     end
     


    S2:begin
        if(x==1'b1)
         next_state = S3;
        else
         next_state = S0;
     end


     S3:begin
        if(x==1'b0)
         next_state = S2;
        else
         next_state = S1;
     end
     
     default: next_state = S0;
     
    endcase

end

// output logic


always @(*)begin
    case(state)

    S0: z = 1'b0;
    S1: z = 1'b0;
    S2: z = 1'b0;
    S3: z = 1'b1;

    default: z = 1'b0;

    endcase
end

endmodule







     
