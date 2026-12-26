
module single_port_ram(

    input clk,
    input we,
    input [2:0] addr,
    input [7:0] data_in,

    output reg [7:0] data_out

);

// Memory declaration
reg [7:0] mem [0:7];

// Always block
always @(posedge clk) begin

    if (we) begin
        // Write operation
        mem[addr] <= data_in;
    end

    else begin
        // Read operation
        data_out <= mem[addr];
    end

end

endmodule
