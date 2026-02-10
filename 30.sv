//virtual class cannot be construct directly using new()
virtual class packet;
	integer i=1;
	function integer init();
		init=i;
	endfunction
endclass

module top;
	initial begin
		packet p1=new();
	end
endmodule

//# ** Fatal: (vsim-8250) 30.sv (11): Class allocator method 'new' called on abstract class 'packet'.
