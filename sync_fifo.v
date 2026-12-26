
module sync_fifo(

    input clk,
    input reset,
    input wr_en,
    input rd_en,
    input [7:0] data_in,

    output reg [7:0] data_out,
    output full,
    output empty

);

// Memory: 4 locations, each 8 bits
reg [7:0] mem [0:3];

// Pointers and count
reg [1:0] wr_ptr;
reg [1:0] rd_ptr;
reg [2:0] count;

// Accepted operations
wire do_write;
wire do_read;

assign full  = (count == 4);
assign empty = (count == 0);

assign do_write = wr_en && !full;
assign do_read  = rd_en && !empty;

// FIFO operations
always @(posedge clk or posedge reset) begin

    if (reset) begin
        wr_ptr   <= 0;
        rd_ptr   <= 0;
        count    <= 0;
        data_out <= 0;
    end

    else begin

        // Write operation
        if (do_write) begin
            mem[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1;
        end

        // Read operation
        if (do_read) begin
            data_out <= mem[rd_ptr];
            rd_ptr <= rd_ptr + 1;
        end

        // Count update
        case ({do_write, do_read})

            2'b10: count <= count + 1;
            2'b01: count <= count - 1;
            default: count <= count;

        endcase

    end
end

endmodule
