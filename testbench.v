`include"design.v"
`timescale 1ns/1ps
module tb;
	reg clk,res,data;
	wire pattern_detect;
	fsm_mealy_model dut(clk,res,data,pattern_detect);
	integer count;
	always #5 clk=~clk;
	initial begin
		clk=0;
		res=1;
		data=0;
		count=0;
		repeat(2) @(posedge clk);
		res=0;
		repeat(50) begin
			@(posedge clk)
			data=$random & 1;
			#10;
		end
		$display("Pattern_count=%0d",count);
		$finish;
	end
	always @(posedge clk) begin
		if(pattern_detect) count=count+1;
	end
endmodule
