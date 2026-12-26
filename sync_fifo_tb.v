
module sync_fifo_tb;

reg clk;
reg reset;
reg wr_en;
reg rd_en;
reg [7:0] data_in;

reg [7:0] expected_mem [0:3];
integer i;

wire [7:0] data_out;
wire full;
wire empty;

// DUT instantiation
sync_fifo uut(
    .clk(clk),
    .reset(reset),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

// Clock generation
always #5 clk = ~clk;

// Test sequence
initial begin

    $dumpfile("sync_fifo_tb.vcd");
    $dumpvars(0, sync_fifo_tb);

    // Expected data initialization
    expected_mem[0] = 10;
    expected_mem[1] = 20;
    expected_mem[2] = 30;
    expected_mem[3] = 40;

    // Signal initialization
    clk = 0;
    reset = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    // Reset
    #10;
    reset = 0;

    // Write four values
    @(negedge clk);
    wr_en = 1;
    data_in = 10;

    @(negedge clk);
    data_in = 20;

    @(negedge clk);
    data_in = 30;

    @(negedge clk);
    data_in = 40;

    @(negedge clk);
    wr_en = 0;

    // Read and scoreboard checking
    rd_en = 1;

    for (i = 0; i < 4; i = i + 1) begin

        @(posedge clk);
        #1;

        if (data_out === expected_mem[i])
            $display("PASS: Expected=%d Actual=%d",
                     expected_mem[i], data_out);
        else
            $display("FAIL: Expected=%d Actual=%d",
                     expected_mem[i], data_out);

    end

    rd_en = 0;

    #20;
    $finish;

end

// Monitor
initial begin
    $monitor("Time=%0t | WR=%b | RD=%b | DATA_IN=%d | DATA_OUT=%d | COUNT=%d | FULL=%b | EMPTY=%b",
             $time, wr_en, rd_en, data_in, data_out,
             uut.count, full, empty);
end

endmodule
