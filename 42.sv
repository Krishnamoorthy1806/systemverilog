//encapsualtion
//without local qualifier
/*
class packet;
	int i;
endclass

module top;
	initial begin
		packet p1=new();
		p1.i=10;
		$display("value of=%0d",p1.i);
	end
endclass
//# value of=10

//with local qualifier
class packet;
	local int i;
endclass

module top;
	initial begin
		packet p1=new();
		p1.i=10;
		$display("value of=%0d",p1.i);
	end
endclass
//** Error (suppressible): (vlog-8688) 42.sv(11): Illegal access to local member i.

//access within scope
class packet;
	local int i;
	function void display(int a);
		i=a;
		$display("value of i=%0d",i);
	endfunction
endclass

module top;
	initial begin
		packet p1=new();
		p1.display(10);
	end
endmodule
*/
//# value of i=10

//access within scope
class packet;
	local int i;
endclass

class child_packet extends packet;
	function void display(int a);
		i=a;
		$display("value of i=%0d",i);
	endfunction
endclass

module top;
	initial begin
		child_packet p1=new();
		p1.display(10);
	end
endmodule
//** Error (suppressible): (vlog-8688) 42.sv(57): Illegal access to local member i.
