//pure virtual method
virtual class packet;
	integer i;
	pure virtual function void init(int a);
	//endfunction  ** at 33.sv(5): near "endfunction": syntax error, unexpected endfunction, expecting function or task or 
endclass

class child_packet extends packet;
	function void init(int a);
		i=-a;
		$display("value of i=%0d",i);
	endfunction
endclass

module top;
	initial begin
		child_packet c1=new();
		c1.init(5);
	end
endmodule

//# value of i=-5
