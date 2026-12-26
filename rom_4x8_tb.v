module rom_4x8_tb;

reg  [1:0] address;

wire [7:0] data_out;

rom_4x8 uut(

.address(address),
.data_out(data_out)
);

initial begin
  
  $dumpfile("rom_4x8_tb.vcd");
  $dumpvars(0,rom_4x8_tb);

  address = 2'b00;
  #10;
  $display("Address=%b | Data=%d",address, data_out);

  address = 2'b01;
  #10;
  $display("Address=%b | Data=%d",address, data_out);

  address = 2'b10;
  #10;
  $display("Address=%b | Data=%d",address, data_out);

  address = 2'b11;
  #10;
  $display("Address=%b | Data=%d",address, data_out);

   $finish;


end


endmodule







