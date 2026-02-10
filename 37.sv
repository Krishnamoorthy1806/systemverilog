//polymorphism part 4
//with child class properties
class packet;
	int a,b;
	function void display();
		$display("base class value of a=%0d b=%0d",a,b);
	endfunction
endclass

class child_packet extends packet;
	int a,b;
	function void display();
		$display("child class value of a=%0d b=%0d",a,b);
	endfunction
endclass 

module top;
	initial begin
		child_packet c1=new();
		packet p1=c1;
		p1.a=10;
		p1.b=20;
		c1.a=30;
		c1.b=40;
	end
endmodule

//# base class value of a=10 b=20
//# child class value of a=30 b=40

//without child class properties
class packet;
	int a,b;
	function void display();
		$display("base class value of a=%0d b=%0d",a,b);
	endfunction
endclass

class child_packet extends packet;
	function void display();
		$display("child class value of a=%0d b=%0d",a,b);
	endfunction
endclass 

module top;
	initial begin
		child_packet c1=new();
		packet p1=c1;
		p1.a=10;
		p1.b=20;
		c1.a=30;
		c1.b=40;
	end
endmodule
//# base class value of a=30 b=40
//# child class value of a=30 b=40
