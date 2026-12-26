module traffic_light_fsm(

input clk,
input reset,
output reg [2:0] light
);

//  state declaration
 
 localparam RED = 2'b00;
 localparam GREEN = 2'b01;
 localparam YELLOW = 2'b10;

 // state registers

 reg [1:0] current_state;
 reg [1:0] next_state;


 // sequential logic

 always @(posedge clk or posedge reset) begin

    if (reset)
     current_state <= RED;

     else

     next_state <= current_state;

 end

 // next logic


 always @(*)
 begin

   case(current_state)

   RED :
     next_state = GREEN;


   GREEN :
     next_state = YELLOW;

   YELLOW : 
     next_state = RED;

    
    default :
     next_state = RED;

   endcase

 end

 


// output logic

always @(*) begin

    case(current_state)

    RED :
     light = 3'b100;

    GREEN :
     light = 3'b010;

    YELLOW : 
     light = 3'b001;

    default :
     light = 3'b100;

    endcase

end

endmodule



  
