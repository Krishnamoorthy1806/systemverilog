//signed and unsigned
module top();
	bit [7:0]a;
	byte b;
	initial begin
		a=-20;
		b=-20;
		$display("a=%0d  %b ",a,a);
		$display("b=%0d  %b ",b,b);
	end
endmodule

//# a=236  11101100 
//# b=-20  11101100 

//bit vectors as signed
module top1();
	bit signed[7:0]a;
	byte b;
	initial begin
		a=-20;
		b=-20;
		$display("a=%0d  %b ",a,a);
		$display("b=%0d  %b ",b,b);
	end
endmodule

//# a=-20  11101100 
//# b=-20  11101100 

//byte as unsigned
module top2();
	bit [7:0]a;
	byte unsigned b;
	initial begin
		a=-20;
		b=-20;
		$display("a=%0d  %b ",a,a);
		$display("b=%0d  %b ",b,b);
	end
endmodule

//# a=236  11101100 
//# b=236  11101100 

