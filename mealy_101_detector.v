module mealy_101_detector(

input clk,
input reset,
input x,
output reg z

);

// state declaration

localparam S0 = 2'b00;
localparam S1 = 2'b10;
localparam S2 = 2'b01;

// state registers
 reg [1:0] current_state;
 reg [1:0] next_state;


// sequentail logic


always @(posedge clk or posedge reset) begin

    if(reset)

    current_state <= S0;

    else

    current_state <= next_state;

end

// next state logic

always @(*) begin

    case(current_state)

    S0:
    begin
        if(x == 1'b0)
         next_state = S0;
        else 
         next_state = S1;
    end
   

   S1 :
   begin
    if (x == 1'b0)
     next_state = S2;
    else
     next_state = S1;
   end


    S2 :
    begin
    if (x == 1'b0)
     next_state = S0;
    else 
     next_state = S1;

    end

    default next_state = S0;


    endcase
    


end


    // output logic

  always @(*)begin

    case(current_state)

    S0 : z = 1'b0;

    S1 : z = 1'b0;
    
    S2 :
    begin
        if(x == 1'b1)
          z = 1'b1;
        else
          z = 1'b0;

    end

    default : z = 1'b0;

    endcase

  end
endmodule


