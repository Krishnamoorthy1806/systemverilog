//equality operators example
module top();
	logic[3:0]a,b,c;
	logic f;
	initial begin
		a=4'bx01x;
		b=4'bx00x;
		f=(a===b);
		$display("===:a=%b b=%b f=%b",a,b,f);
		f=(a!==b);
		$display("!==:a=%b b=%b f=%b",a,b,f);
		f=(a==b);
		$display("==:a=%b b=%b f=%b",a,b,f);
		f=(a!=b);
		$display("!=:a=%b b=%b f=%b",a,b,f);
		$display("---------------------------------------------------------------");
		a=4'b101x;
		b=4'b100x;
		f=(a===b);
		$display("===:a=%b b=%b f=%b",a,b,f);
		f=(a!==b);
		$display("!==:a=%b b=%b f=%b",a,b,f);
		f=(a==b);
		$display("==:a=%b b=%b f=%b",a,b,f);
		f=(a!=b);
		$display("!=:a=%b b=%b f=%b",a,b,f);
		$display("---------------------------------------------------------------");
		a=4'b10xx;
		b=4'b11xx;
		f=(a===b);
		$display("===:a=%b b=%b f=%b",a,b,f);
		f=(a!==b);
		$display("!==:a=%b b=%b f=%b",a,b,f);
		f=(a==b);
		$display("==:a=%b b=%b f=%b",a,b,f);
		f=(a!=b);
		$display("!=:a=%b b=%b f=%b",a,b,f);
	end
endmodule

/*
# ===:a=x01x b=x00x f=0
# !==:a=x01x b=x00x f=1
# ==:a=x01x b=x00x f=0
# !=:a=x01x b=x00x f=1
# ---------------------------------------------------------------
# ===:a=101x b=100x f=0
# !==:a=101x b=100x f=1
# ==:a=101x b=100x f=0
# !=:a=101x b=100x f=1
# ---------------------------------------------------------------
# ===:a=10xx b=11xx f=0
# !==:a=10xx b=11xx f=1
# ==:a=10xx b=11xx f=0
# !=:a=10xx b=11xx f=1
*/

module top1();
	reg[3:0]R1,R2,R3,R4;
	reg f;
	initial begin
		R1=4'b10x0;
		R2=4'b100x;
		R3=4'bzx00;
		R4=4'b1000;
		f=(R1===R2);
		$display("===:R1=%b R2=%b f=%b",R1,R2,f);
		f=(R1!==R2);
		$display("!==:R1=%b R2=%b f=%b",R1,R2,f);
		f=(R1==R2);
		$display("==:R1=%b R2=%b f=%b",R1,R2,f);
		f=(R1!=R2);
		$display("!=:R1=%b R2=%b f=%b",R1,R2,f);
		f=(R1==?R4);
		$display("==?:R1=%b R4=%b f=%b",R1,R4,f);
		f=(R1!=?R4);
		$display("==?:R1=%b R4=%b f=%b",R1,R4,f);
		f=(R1==?R2);
		$display("==?:R1=%b R2=%b f=%b",R1,R2,f);
		f=(R1!=?R2);
		$display("!=?:R1=%b R2=%b f=%b",R1,R2,f);
		f=(R4==?R1);
		$display("==?:R4=%b R1=%b f=%b",R4,R1,f);
		f=(R4!=?R1);
		$display("!=?:R4=%b R1=%b f=%b",R4,R1,f);
	end
endmodule
/*
# ===:R1=10x0 R2=100x f=0
# !==:R1=10x0 R2=100x f=1
# ==:R1=10x0 R2=100x f=x
# !=:R1=10x0 R2=100x f=x
# ==?:R1=10x0 R4=1000 f=x
# ==?:R1=10x0 R4=1000 f=x
# ==?:R1=10x0 R2=100x f=x
# !=?:R1=10x0 R2=100x f=x
# ==?:R4=1000 R1=10x0 f=1
# !=?:R4=1000 R1=10x0 f=0
*/
