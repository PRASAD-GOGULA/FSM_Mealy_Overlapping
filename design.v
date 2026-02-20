//Mealy FSM (overlapping) for detecting the bit pattern 01011
module fsm_mealy_model(input clk,res,data,output reg pattern_detect);
	localparam SR    = 5'b00001,
			   S0    = 5'b00010,
			   S01   = 5'b00100,
			   S010  = 5'b01000,
			   S0101 = 5'b10000;
	reg [4:0]state,next_state;
	always @(posedge clk) begin
		if(res) 
			state<=SR;
		else 
			state<=next_state;
	end
	always @(*) begin
		next_state=state;
		pattern_detect=0;
		case(state)
			SR:begin
				if(data==0) begin
					next_state=S0;
				end
				else next_state=SR;
			end
			S0:begin
				if(data==1) begin
					next_state=S01;
				end
				else next_state=S0;
			end
			S01:begin
				if(data==0) begin
					next_state=S010;
				end
				else next_state=SR;
			end
			S010:begin
				if(data==1) begin
					next_state=S0101;
				end
				else next_state=S0;
			end
			S0101:begin
				if(data==1) begin
					next_state=SR;
					pattern_detect=1;
				end
				else next_state=S010;
			end
			default:next_state=SR;
		endcase
	end
endmodule
