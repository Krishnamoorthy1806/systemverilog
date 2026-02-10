//virtual class
virtual class packet;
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
		$display("value of i=%0d",c1.i);
		j=c1.init();
		$display("value of j=%0d",j);
	end
endmodule

//# value of i=2
//# value of j=-2
