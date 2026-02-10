//passing by value and passing by reference in class
class sample;
	function incr_count(ref int count,input int num);
		count=count+1;
		num=20;
	endfunction
endclass

module top;
	int a,b;
	sample s=new();
	initial begin
		a=10;b=22;
		$display("a=%0d",a);
		$display("b=%0d",b);
		s.incr_count(a,b);
		$display("a=%0d",a);
		$display("b=%0d",b);
	end
endmodule

//# a=10
//# b=22
//# a=11
//# b=22
