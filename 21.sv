//function calling by value
/*module top;
	int a,b,c;
	function void sum(input int a,b,output int c);
		a=a+10;
		c=a+b;
		$display("a=%0d",a);
	endfunction

	initial begin
		a=100;
		b=200;
		$display("Before function calling");
		$display("a=%0d b=%0d c=%0d",a,b,c);
		sum(a,b,c);
		$display("After function calling");
		$display("a=%0d b=%0d c=%0d",a,b,c);
	end
endmodule*/
//# Before function calling
//# a=100 b=200 c=0
//# a=110
//# After function calling
//# a=100 b=200 c=310


//function calling by reference
module top;
	int a,b,c;
	function automatic void sum(ref int a,b,output int c);
		a=a+10;
		c=a+b;
		$display("a=%0d",a);
	endfunction

	initial begin
		a=100;
		b=200;
		$display("Before function calling");
		$display("a=%0d b=%0d c=%0d",a,b,c);
		sum(a,b,c);
		$display("After function calling");
		$display("a=%0d b=%0d c=%0d",a,b,c);
	end
endmodule
//# Before function calling
//# a=100 b=200 c=0
//# a=110
//# After function calling
//# a=110 b=200 c=310
