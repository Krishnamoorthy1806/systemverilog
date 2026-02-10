//implementation full adder logic using class
class fa;
	rand bit a,b,c;
		bit sum,carry;
	
	function print();
		{sum,carry}=a+b+c;
		$display("a=%b b=%b c=%b sum=%b carry=%b",a,b,c,sum,carry);
	endfunction
endclass

module top;
	fa f1;
	initial begin
		repeat(10)begin
			f1=new();
			f1.randomize();
			f1.print();
		end
	end
endmodule
/*
# a=1 b=0 c=0 sum=0 carry=1
# a=1 b=0 c=1 sum=1 carry=0
# a=1 b=0 c=0 sum=0 carry=1
# a=1 b=0 c=1 sum=1 carry=0
# a=1 b=1 c=1 sum=1 carry=1
# a=1 b=1 c=0 sum=1 carry=0
# a=0 b=1 c=0 sum=0 carry=1
# a=1 b=1 c=0 sum=1 carry=0
# a=1 b=0 c=0 sum=0 carry=1
# a=0 b=1 c=1 sum=1 carry=0
*/
