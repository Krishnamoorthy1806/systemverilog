//-->default value of all the system verilog datatypes
module top();
	bit a;
	logic b;
	byte c;
	reg d;
	int e;
	shortint f;
	longint g;
	real h;
	shortreal i;
	time j;
	realtime k;
	integer l;
	wire m;
	wand n;
	wor o;
	tri p;

	initial begin
		$display("Bit_Default value:-%b",a);
		$display("Logic_Default value:-%b",b);
		$display("Byte_Default value:-%b",c);
		$display("Reg_Default value:-%b",d);
		$display("Int_Default value:-%b",e);
		$display("Shortint_Default value:-%b",f);
		$display("Longint_Default value:-%b",g);
		$display("Real_Default value:-%b",h);
		$display("Shortreal_Default value:-%b",i);
		$display("Time_Default value:-%b",j);
		$display("Realtime_Default value:-%b",k);
		$display("Integer_Default value:-%b",l);
		$display("Wire_Default value:-%b",m);
		$display("Wand_Default value:-%b",n);
		$display("Wor_Default value:-%b",o);
		$display("Tri_Default value:-%b",p);
	end

endmodule

/*
# Bit_Default value:-0
# Logic_Default value:-x
# Byte_Default value:-00000000
# Reg_Default value:-x
# Int_Default value:-00000000000000000000000000000000
# Shortint_Default value:-0000000000000000
# Longint_Default value:-0000000000000000000000000000000000000000000000000000000000000000
# Real_Default value:-00000000000000000000000000000000
# Shortreal_Default value:-00000000000000000000000000000000
# Time_Default value:-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
# Realtime_Default value:-00000000000000000000000000000000
# Integer_Default value:-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
# Wire_Default value:-z
# Wand_Default value:-z
# Wor_Default value:-z
# Tri_Default value:-z
*/
