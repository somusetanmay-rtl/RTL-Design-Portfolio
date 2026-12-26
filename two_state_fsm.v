module two_state_fsm(

input clk,
input reset,
input x,
output reg z
);

parameter S0 = 1'b0,
          S1 = 1'b1;


reg state;
reg next_state;

// sequential logic

always @(posedge clk or posedge reset) begin

    if(reset)
      state <= S0;
    else
      state <= next_state;

end

// next state logic 

always @(*) begin

    next_state = S0;

    case(state)

      S0:begin
        if(x)
         next_state = S1;

        else 
        next_state = S0;
      end

      S1:begin
        if(x)
         next_state = S1;

        else
         next_state = S0;
      end

      default: next_state = S0;

    endcase
end

// output logic

always @(*)begin
    case(state)
     S0: z = 1'b0;
     S1: z = 1'b1;

     default: z = 1'b0;

    endcase

end 

endmodule 


