//shift operators example
module top();
	int unsigned a;
	initial begin
		a=7>>4;
		$display("a=%0d %0b",a,a);
		a=7>>3;
		$display("a=%0d %0b",a,a);
		a=7>>2;
		$display("a=%0d %0b",a,a);
		a=15<<4;
		$display("a=%0d %0b",a,a);
		a=-3<<2;
		$display("a=%0d %0b",a,a);
		a=-7<<2;
		$display("a=%0d %0b",a,a);
		a=-2<<1;
		$display("a=%0d %0b",a,a);
	end
endmodule

/*
-------------------a is signed---------------------------
# a=0 0
# a=0 0
# a=1 1
# a=240 11110000
# a=-12 11111111111111111111111111110100
# a=-28 11111111111111111111111111100100
# a=-4 11111111111111111111111111111100

------------------a is unsigned------------------------
# a=0 0
# a=0 0
# a=1 1
# a=240 11110000
# a=4294967284 11111111111111111111111111110100
# a=4294967268 11111111111111111111111111100100
# a=4294967292 11111111111111111111111111111100
*/

module top1();
	int unsigned a,b,c,d;
	initial begin
		c=-40;
		d=-40;
		c>>>=2;
		d>>=2;
		$display("c=%0d",c);
		$display("d=%0d",d);
		c=-4;
		d=-4;
		c<<<=2;
		d<<=2;
		$display("c=%0d",c);
		$display("d=%0d",d);
	end
endmodule

/*
------------signed-----------------
# c=-10
# d=1073741814
# c=-16
# d=-16
---------------usigned---------------
# c=1073741814
# d=1073741814
# c=4294967280
# d=4294967280
*/

module top2();
	byte a,b,c,d,e;
	initial begin
		a=-20;
		b=a<<<2;
		c=a>>>2;
		d=a<<2;
		e=a>>2;
		$display("a=%0d b=%0d c=%0d d=%0d e=%0d",a,b,c,d,e);
	end
endmodule
/*
 a=-20 b=-80 c=-5 d=-80 e=59
*/
