//encapsulation 
//protected qualifier accessed in subclass
/*
class packet;
	protected int i;
endclass

class child_packet extends packet;
	function void display(int a);
		i=a;
		$display("value of i=%0d",i);
	endfunction
endclass

module top;
	initial begin
		child_packet c1=new();
		c1.display(10);
	end
endmodule
*/
//# value of i=10

//protected qualifier accessed in outside the class scope
class packet;
	protected int i;
endclass

class child_packet extends packet;
	function void display(int a);
		i=a;
		$display("value of i=%0d",i);
	endfunction
endclass

module top;
	initial begin
		child_packet c1=new();
		c1.display(10);
		$display("value of i=%0d",i);
	end
endmodule

//# value of i=10
//** Error (suppressible): (vlog-8688) 43.sv(40): Illegal access to protected member i.
//Full name of member: design_sv_unit::packet::i
//Full name of calling scope: outside a class context

