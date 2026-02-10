//-->consider a string as "vlsiuru"and perform the reversal operation of th e string?
module top();
	string str1,str2;
	initial begin
		str1="vlsiguru";
		str2=str1;
		for(int i=0;i<str1.len();i++)begin
			str2.putc(i,str1[str1.len()-1-i]);
		end
		$display("str1=%0s",str1);
		$display("str2=%0s",str2);
	end
endmodule

//# str1=vlsiguru
//# str2=urugislv
