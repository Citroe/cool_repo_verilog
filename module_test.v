module test;
	reg a, b;
	wire x;
 	
	orgate uut (.a(a), .b(b), .x(x));

	initial begin
		$monitor("a = %b, b = %b, x = %b", a, b, x);
		a = 0; b = 0;
		#10 a = 0; b = 1;
		#10 a = 1; b = 0;
		#10 a = 1; b = 1;
		#10 $finish;
	end
endmodule
