//-->Examples of integer based datatypes
module top1();
	integer a;
	int b;
	initial begin
		a=4'b10zx;
		b=4'b10zx;
		$display("a=%0b b=%0b",a,b);
	end
endmodule
//# a=10zx b=1000

module top2();
	logic [3:0]a;
	bit [3:0]b;
	initial begin
		a=4'b10zx;
		b=4'b10zx;
		$display("a=%0b b=%0b",a,b);
	end
endmodule
//# a=10zx b=1000

module top3();
	int a=20;
	int b=30;//b=20;
	initial begin
		assert(a==b) $display("A and b are matching");
		else $display("A and b are not matching");
	end
endmodule

/*# A and b are matching
# A and b are not matching */

module top4();
	string name;
	initial begin
		for(int i=0;i<50;i++)begin
		name=$sformatf("env%0d",i);
		$display("name=%s",name);
		end
	end
endmodule

//string reversal
module top5();
	string str1,str2;
	initial begin
		str1="krishnamoorthy";
		str2=str1;
		for(int i=0;i<str1.len();i++)begin
			str2.putc(i,str1[str1.len()-1-i]);
		end
		$display("str1=%s",str1);
		$display("str2=%s",str2);
	end
endmodule


