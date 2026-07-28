module uart_bench(
	output clk,
	output rst,
	output uart_rx,
	input uart_tx);


reg clock = 0;
assign rst = 0;

always clock = #5 !clock;

reg reset = 0;

initial reset = #100 1;
initial reset = #200 0;

initial
begin
//	$display("clk is %d", clock);
	$dumpvars;
	#2000000 $finish;
end

//wire reset = 1;

assign clk = clock;

led_counter sim(clock, tx);

//uart_test good(clock, reset, rx_good, tx_good);


initial $monitor("clock is now %d \ntx is now %d", clock, tx);

endmodule
