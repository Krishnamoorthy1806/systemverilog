//string format function
module top();
	string name;
	initial begin
		for(int i=0;i<10;i++)begin
			//$sformat(name,"env%0d",i);//system task
			name=$sformatf("env%0d",i);//system function
			$display("name=%s",name);
		end
	end
endmodule

/*
# name=env0
# name=env1
# name=env2
# name=env3
# name=env4
# name=env5
# name=env6
# name=env7
# name=env8
# name=env9
*/

//string reversal
module top1();
	string str="verilog";
	string str1;
	initial begin
		str1=str;
		for(int i=0;i<str.len();i++)begin
			//str[i]=str1[str1.len()-1-i];//without using putc method
			str.putc(i,str1[str1.len()-1-i]);//by using putc method
		end
		$display("str=%s",str);
		$display("str1=%s",str1);
	end
endmodule

/*
# str=golirev
# str1=verilog

# str=golirev
# str1=verilog

*/
