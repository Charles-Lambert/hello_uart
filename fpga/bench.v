module uart_bench(
	output clk,
	output rst,
	output uart_rx,
	input uart_tx);


reg clock = 0;
assign rst = 0;

always clock = #5 !clock;

reg reset = 0;
always reset = #400000 !reset;

initial
begin
//	$display("clk is %d", clock);
	$dumpvars;
	#2000000 $finish;
end

//wire reset = 1;

assign clk = clock;

led_counter sim(clock, tx);

initial $monitor("clock is now %d \ntx is now %d", clock, tx);

endmodule
