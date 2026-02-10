//virtual method
//1)without virtual method
class packet;
	integer i=1;
	function integer init();
		init=i;
	endfunction
endclass

class child_packet extends packet;
	integer i=2;
	function integer init();
		init=-i;
	endfunction
endclass

module top;
	int j;
	initial begin
		child_packet c1=new();
			packet p1=c1;
		$display("value of i=%0d",p1.i);
		j=p1.init();
		$display("value of j=%0d",j);
	end
endmodule

//# value of i=1
//# value of j=1

//1)with virtual method
class packet;
	integer i=1;
	virtual function integer init();
		init=i;
	endfunction
endclass

class child_packet extends packet;
	integer i=2;
	function integer init();
		init=-i;
	endfunction
endclass

module top;
	int j;
	initial begin
		child_packet c1=new();
			packet p1=c1;//upcasting
		$display("value of i=%0d",p1.i);
		j=p1.init();
		$display("value of j=%0d",j);
	end
endmodule

//# value of i=1
//# value of j=-2
