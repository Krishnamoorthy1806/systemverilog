//packed array operation
module top();
	bit[7:0]a=8'b1011_0110;
	bit[7:0]b=8'b1100_0101;
	bit[7:0]c;
	bit[15:0]d;
	bit[15:0]e;
	shortint f;
	bit[31:0]g;
	initial begin
		$display("a=%b %0d",a,a);
		$display("b=%b %0d",b,b);
		c=a&b;
		$display("c=%b %0d",c,c);
		d=a*b;
		$display("d=%b %0d",d,d);
		e=a+b;
		$display("e=%b %0d",e,e);
		f={a[4:0],b[7:4],c[5:2]};
		$display("f=%b %0d",f,f);
		g=$random;
		$display("g=%b %0d",g,g);
		g={g[15:0],g[31:16]};
		$display("halfword swaping of g=%b %0d",g,g);
		g={g[7:0],g[15:8],g[23:16],g[31:24]};
		$display("byte swaping of g=%b %0d",g,g);
		g={g[3:0],g[7:4],g[11:8],g[15:12],g[19:16],g[23:20],g[27:24],g[31:28]};
		$display("nibble swaping of g=%b %0d",g,g);
	end
endmodule

/*
# a=10110110 182
# b=11000101 197
# c=10000100 132
# d=1000110000001110 35854
# e=0000000101111011 379
# f=0001011011000001 5825
# g=00010010000101010011010100100100 303379748
# halfword swaping of g=00110101001001000001001000010101 891556373
# byte swaping of g=00010101000100100010010000110101 353510453
# nibble swaping of g=01010011010000100010000101010001 1396842833

*/
