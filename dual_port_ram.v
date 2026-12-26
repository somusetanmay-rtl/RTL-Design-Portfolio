
module dual_port_ram(

    // Port A
    input clk_a,
    input we_a,
    input [2:0] addr_a,
    input [7:0] data_in_a,
    output reg [7:0] data_out_a,

    // Port B
    input clk_b,
    input we_b,
    input [2:0] addr_b,
    input [7:0] data_in_b,
    output reg [7:0] data_out_b

);

    // Memory: 8 locations, 8 bits each
    reg [7:0] mem [0:7];

    // Port A
    always @(posedge clk_a) begin
        if (we_a)
            mem[addr_a] <= data_in_a;
        else
            data_out_a <= mem[addr_a];
    end

    // Port B
    always @(posedge clk_b) begin
        if (we_b)
            mem[addr_b] <= data_in_b;
        else
            data_out_b <= mem[addr_b];
    end

endmodule
