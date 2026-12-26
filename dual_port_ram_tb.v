
module dual_port_ram_tb;

    reg clk_a, clk_b;
    reg we_a, we_b;

    reg [2:0] addr_a, addr_b;
    reg [7:0] data_in_a, data_in_b;

    wire [7:0] data_out_a, data_out_b;

    // DUT
    dual_port_ram uut (
        .clk_a(clk_a),
        .we_a(we_a),
        .addr_a(addr_a),
        .data_in_a(data_in_a),
        .data_out_a(data_out_a),

        .clk_b(clk_b),
        .we_b(we_b),
        .addr_b(addr_b),
        .data_in_b(data_in_b),
        .data_out_b(data_out_b)
    );

    // Clock generation
    always #5 clk_a = ~clk_a;
    always #5 clk_b = ~clk_b;

    initial begin

        $dumpfile("dual_port_ram_tb.vcd");
        $dumpvars(0, dual_port_ram_tb);

        // Initial values
        clk_a = 0;
        clk_b = 0;

        we_a = 0;
        we_b = 0;

        addr_a = 0;
        addr_b = 0;

        data_in_a = 0;
        data_in_b = 0;

        // Write 25 at address 0 using Port A
        @(negedge clk_a);
        we_a = 1;
        addr_a = 0;
        data_in_a = 25;

        // Write 50 at address 1 using Port B
        @(negedge clk_a);
        we_a = 0;
        we_b = 1;
        addr_b = 1;
        data_in_b = 50;

        // Simultaneous write using both ports
        @(negedge clk_a);
        we_a = 1;
        addr_a = 2;
        data_in_a = 75;

        we_b = 1;
        addr_b = 3;
        data_in_b = 100;

        // Read address 0 and 1
        @(negedge clk_a);
        we_a = 0;
        we_b = 0;
        addr_a = 0;
        addr_b = 1;

        // Read address 2 and 3
        @(negedge clk_a);
        addr_a = 2;
        addr_b = 3;

        // Read address 1 and 2
        @(negedge clk_a);
        addr_a = 1;
        addr_b = 2;

        #10;
        $finish;

    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | WE_A=%b ADDR_A=%d DATA_A=%d | WE_B=%b ADDR_B=%d DATA_B=%d",
            $time, we_a, addr_a, data_out_a,
            we_b, addr_b, data_out_b
        );
    end

endmodule
