// Sequential always block

module lab3_fsm(	input [9:0] sw,
						input clk,
						input reset,
						output reg unlock,
						output reg [9:0] state
					);

	reg [8:0] next_state;
	reg [8:0] cur_state;
	
	parameter dig1 = 9;
	parameter dig2 = 9;
	parameter dig3 = 8;
	parameter dig4 = 5;
	
	parameter init = 		9'b1;
	parameter hFirst = 	9'b1 << 1;
	parameter lFirst = 	9'b1 << 2;
	parameter hSecond = 	9'b1 << 3;
	parameter lSecond = 	9'b1 << 4;
	parameter hThird = 	9'b1 << 5;
	parameter lThird = 	9'b1 << 6;
	parameter hFourth = 	9'b1 << 7;
	parameter lFourth = 	9'b1 << 8;


	wire any = sw[1] | sw[2] | sw[3] | sw[4] |
			sw[5] | sw[6] | sw[7] | sw[8] |
			sw[9] | sw[0];

	always @ (posedge clk) begin
		cur_state <= next_state; 
		state <= next_state;
	end

	always @(*) begin

		next_state = init;
		unlock = 0;
		
		case (cur_state)
			init: begin
				if (sw[dig1]) begin
					next_state = hFirst;
				end else begin
					next_state = init;
				end
			end
			
			hFirst: begin
				if (!any) begin
					next_state = lFirst;
				end else begin
					next_state = hFirst;
				end
			end
			
			lFirst: begin
				if (sw[dig2]) begin
					next_state = hSecond;
				end else if (!sw[dig2] & any) begin
					next_state = init;
				end else begin
					next_state = lFirst;
				end
			end
			
			hSecond: begin
				if (!any) begin
					next_state = lSecond;
				end else begin
					next_state = hSecond;
				end
			end
			
			lSecond: begin
				if (sw[dig3]) begin
					next_state = hThird;
				end else if (!sw[dig3] & any) begin
					next_state = init;
				end else begin
					next_state = lSecond;
				end
			end

			
			
			hThird: begin
				if (!any) begin
					next_state = lThird;
				end else begin
					next_state = hThird;
				end
			end
			
			lThird: begin
				if (sw[dig4]) begin
					next_state = hFourth;
					unlock = 1;
				end else if (!sw[dig4] & any) begin
					next_state = init;
				end else begin
					next_state = lThird;
				end
			end
			
			hFourth: begin
				unlock = 1;
				if (!any) begin
					next_state = lFourth;
				end else begin
					next_state = hFourth;
				end
			end
			
			lFourth: begin
				unlock = 1;
				if (any) begin
					next_state = init;
				end else begin
					next_state = lFourth;
				end
			end
		endcase
		if (reset) begin
			next_state = init;
		end
		
	end
	
endmodule

