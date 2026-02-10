//-->String methods
module top1();
	string a ="HELLO";
	string b ="world!";
	string c ="HELLO";
	string d ="hello";
	int i=10;
	string e;
	byte f="W";
	initial begin
		$display("Size of the string a is %0d",a.len());
		$display("1st character of string a is %s",a.getc(1));
		$display("string b in upper case %s",b.toupper());
		$display("string c in lower case %s",c.tolower());
		$display("Case sensitive compare between a and c",a.compare(c));
		$display("Case insensitive compare between a and d",a.icompare(d));
		$display("substring of a is %s",a.substr(1,5));
		$display("String of e is %s",e);
		b.putc(0,f);
		$display("Change the character in string b %s",b);

	end
endmodule

/* Op:-
# Size of the string a is 5
# 1st character of string a is E
# string b in upper case WORLD!
# string c in lower case hello
# Case sensitive compare between a and c          0
# Case insensitive compare between a and d          0
# substring of a is 
# String of e is 
# Change the character in string b World!  */

//-->String operation 1
module top2();
	string a="Hello world";
	string b="Welcome to vlsi";
	string c=".";
	string d="w";
	string e=".com";
	initial begin
		if(a>b)$display("a is greater than b");
		else $display("a is not greater than b");
		if(b>=a)$display("b is greater than or equal to a");
		else $display("b is not greater than or equal to a");
		if(d<e)$display("d is less than e");
		else $display("d is not less than e");
		if(c<=d)$display("c is less than or equal to d");
		else $display("d is not less than or equal to d");
		$display("concatenation of a,b,c is %s",{a,b,c});
		$display("Replication of d is %s",{{3{d}},e});

	end

endmodule
/* OP
a is not greater than b
# b is greater than or equal to a
# d is not less than e
# c is less than or equal to d
# concatenation of a,b,c is Hello worldWelcome to vlsi.
# Replication of d is www.com */

//-->string operation 2
module top3();
	string a="HELLO WORLD";
	string b="Hello world";
	string c="Welcome to vlsi";
	initial begin
		if(a==b)$display("a is equal to b");
		else $display("a is not equal to b");
		if(a!=c)$display("a is not equal to c");
		else $display("a is equal to b");
		for(int i=0;i<5;i++) 
		$display("%s",a[i]);
	end
endmodule
/* OP
# a is not equal to b
# a is not equal to c
# H
# E
# L
# L
# O
*/

