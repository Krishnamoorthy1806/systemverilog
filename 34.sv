//polymorphism part 1
//1)normal
class packet;
	int i=1;
	function int init();
		init=i;
	endfunction
endclass

class child_packet extends packet;
	int i=2;
	function int init();
		init=-i;
	endfunction
endclass

module top;
	int i,j;
	initial begin
		packet p1=new();
		child_packet c1=new();
		i=p1.init();
		$display("value of i=%0d",i);
		j=c1.init();
		$display("value of j=%0d",j);
	end
endmodule

//# value of i=1
//# value of j=-2

//without virtual upcasting
class packet;
	int i=1;
	function int init();
		init=i;
	endfunction
endclass

class child_packet extends packet;
	int i=2;
	function int init();
		init=-i;
	endfunction
endclass

module top;
	int i;
	initial begin
		child_packet c1=new();
			packet p1=c1;
		i=p1.init();
		$display("value of i=%0d",i);
	end
endmodule
//# value of i=1

//with virtual upcasting
class packet;
	int i=1;
	virtual function int init();
		init=i;
	endfunction
endclass

class child_packet extends packet;
	int i=2;
	function int init();
		init=-i;
	endfunction
endclass

module top;
	int i;
	initial begin
		child_packet c1=new();
			packet p1=c1;
		i=p1.init();
		$display("value of i=%0d",i);
	end
endmodule
//# value of i=-2



