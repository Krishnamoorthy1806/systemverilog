//polymorphism part 3
class packet;
	integer i=1;
endclass

class child_packet extends packet;
	integer i=2;
	function integer init();
		init=-1;
	endfunction
endclass

module top;
	int j;
	initial begin
		child_packet c1=new();
		packet p1=c1;
		j=p1.init();
		$display("value of j=%0d",j);
	end
endmodule 

//** Error (suppressible): (vlog-13276) 36.sv(18:4): Could not find field/method name (init) in 'p1' of 'p1.init'.
