module top1();
	string str;
	int a;
	byte c="B";
	initial begin
		repeat(10)begin
			a=$urandom_range(65,97);
			str=string'(a);
			$display("a=%0d",a);
			$display("str=%0s",str);
		end
			$display("char=%c",c);
	end
endmodule

module top2();
	reg[15:0]a;
	initial begin
		for(int i=0;i<16;i++)begin
			if(i%2==0) a[i]=1'b1;
			else a[i]=1'b0;
		end
			$display("a=%b",a);
	end
endmodule

module top3();
	bit a [9:0];
	initial begin
		for(int i=0;i<10;i++)begin
			if(i%2==0) a[i]=1'b1;
			else a[i]=1'b0;
		end
		$display("a=%p",a);
	end
endmodule




