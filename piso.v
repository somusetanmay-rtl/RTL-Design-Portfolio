module piso(
    input clk,
    input reset,
    input load,
    input [3:0] D,
    output wire Serial_Out
);

reg [3:0] Q;

assign Serial_Out = Q[0];

always @(posedge clk or posedge reset) begin

    if (reset)
        Q <= 4'b0000;

    else if (load)
        Q <= D;

    else
        Q <= {1'b0, Q[3:1]};

end

endmodule