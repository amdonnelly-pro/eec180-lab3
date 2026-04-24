
lab3_fsm my_fsm(
	.clk(ADC_CLK_10),
	.sw(SW),
	.unlock(HEX0[0]),
	.state(LEDR)
  );
  
  
  module part3_my_instance (
	input ADC_CLK_10,
	input [9:0] SW,
	output [6:0] SW,
	output [6:0] HEX0
  
  