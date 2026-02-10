//with super keyword in constructor
class parent_cls;
	int addr;
	function new(int addr);
		this.addr=addr;
	endfunction
endclass

class child_cls extends parent_cls;
	int data;
	function new(int addr,int data);
		//this.data=data; //invalid declaration we need to declare after super keyword
		super.new(addr);
		this.data=data;
	endfunction
endclass

module top;
	initial begin
		child_cls c1;
		c1=new(15,8);
		$display("value of addr=%0h data=%0h",c1.addr,c1.data);
	end
endmodule*/

//** at 23.sv(12): The call to "super.new" must be the first statement in the constructor.

//# value of addr=f data=8

//without super keyboard in constructor
class parent_cls;
	int addr;
	function new();
		addr=15;
		$display("parent class value of addr=%0h",addr);
	endfunction
endclass

class child_cls extends parent_cls;
	int data;
	function new();
		data=8;
		$display("child class value of data=%0h",data);
	endfunction
endclass

module top;
	initial begin
		child_cls c1;
		c1=new();
	end
endmodule
