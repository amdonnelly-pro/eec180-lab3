module lab3_tb;

  // Set your password here (Default 1234)
  parameter DIGIT1 = 1 << 9; // 9
  parameter DIGIT2 = 1 << 9; // 9
  parameter DIGIT3 = 1 << 8; // 8
  parameter DIGIT4 = 1 << 5; // 5

  // Inputs
  reg clk;
  reg [9:0] sw;
  reg [9:0] LEDR;
  reg asdf;
  

  // Output
  wire unlock;
  wire [9:0] ghjk;

  // Instantiate the Unit Under Test (UUT)
  lab3_fsm uut (
    .clk(clk),
    .sw(sw),
    .unlock(unlock),
	 .reset(asdf),
	 .state(ghjk)
  );

  // Clock generation: 10ns period
  always #5 clk = ~clk;

  // Test sequence
  initial begin
    // Initialize inputs
    clk = 0;
    sw = 0;

    // Hold reset-like idle state for a bit
    #20

    $display("Starting Test 1: Correct unlock sequence...");

    // Cycle 1: sw = DIGIT1
    sw = DIGIT1; #10;
    sw = 0; #10;

    // Cycle 2: sw = DIGIT2
    sw = DIGIT2; #10;
    sw = 0; #10;

    // Cycle 3: sw = DIGIT3
    sw = DIGIT3; #10;
    sw = 0; #10;

    // Cycle 4: sw = DIGIT4 -> unlock expected
    sw = DIGIT4; #10;

    if (unlock != 1) begin
      $error("FAILED: Unlock should be HIGH after correct sequence.");
    end else begin
      $display("PASSED: Unlock correctly asserted.");
    end

    // Wait in unlocked state
    sw = 0; #10;

    // Trigger reset by setting any input high
    sw = 1; #10;

    if (unlock !== 0) begin
      $error("FAILED: Unlock should be LOW after input high post-unlock.");
    end else begin
      $display("PASSED: Unlock correctly de-asserted.");
    end

    // Additional test: incorrect sequence
    $display("Starting Test 2: Incorrect sequence...");

    sw = DIGIT1; #10;
    sw = DIGIT2; #10;  // Skipping the required 00 cycle here!
    sw = DIGIT3; #10;
    sw = 0; #10;
    sw = DIGIT4; #10;

    if (unlock !== 0) begin
      $error("FAILED: Unlock should remain LOW for incorrect sequence.");
    end else begin
      $display("PASSED: Unlock correctly stayed LOW for bad sequence.");
    end
	 
	 // Custom test 1: Failure
	 
	 sw = DIGIT3; #10; // skipping  the zero cycles we need, just another error
	 sw = DIGIT3; #10;
	 sw = DIGIT3; #10;
	 sw = DIGIT3; #10;
	 
	if (unlock !== 0) begin
		$error("Failure: Unlock went HIGH but should be low for incorrect sequence");
	 end else begin
		$display("Pass: Unlock has remained low");
	end
	
	// Custom test 2: Success
	
	sw = DIGIT1; #30; sw = 0; #10;
	sw = DIGIT2; #30; sw = 0; #10;
	sw = DIGIT3; #30; sw = 0; #10;
	sw = DIGIT4; #30; sw = 0; #10;
	
	if (unlock !==  1) begin
		$error("Failure: Unlock is not HIGH for the correct sequence");
	end else begin
		$display("Pass: Unlock is now HIGH for the correct sequence");
	end
	 

   $display("All tests completed.");
   $stop;
  end

endmodule
