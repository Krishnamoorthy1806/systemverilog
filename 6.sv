//string and its methods
module top();
	string str="VERILOG";
	string str1="verilog";
	string str2;
	byte a;
	initial begin
		str2=str;
		$display("---------------------------string methods----------------------------------");
		$display("----------------Length method------------------------------");
		$display("length of the string str=%0d",str.len());
		$display("----------------putc method------------------------------");
		str.putc(5,"C");
		$display("str=%0s",str);
		$display("----------------getc method------------------------------");
		a=str.getc(5);
		$display("character=%c",a);
		$display("----------------toupper method------------------------------");
		$display("str1=%0s",str1.toupper());
		$display("-------------------------------------------------------------------------");
		$display("----------------tolower method------------------------------");
		$display("str=%0s",str.tolower());
		$display("----------------case sensitive compare method------------------------------");
		$display("(str1==str2)%0d",str1.compare(str2));
		$display("----------------case insensitive compare method------------------------------");
		$display("(str1==str2)%0d",str1.icompare(str2));
		$display("----------------sting slicing method------------------------------");
		$display("strnew=%s",str1.substr(1,5));
		$display("-------------------------------------------------------------------------");

	end
endmodule
