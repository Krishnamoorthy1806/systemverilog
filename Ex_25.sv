//example of operators
module top();
	reg[4:0]a;
	reg[4:0]b;
	reg [4:0]y;
	initial begin
		a=5'b1010x;
		b=5'bxx110;
		y=a&b;
		$display("Y=%b",y);
	end
endmodule

