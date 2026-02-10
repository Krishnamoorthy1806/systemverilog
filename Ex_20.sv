//Example of array
module top1();
	byte byteA1[9:0];
	byte byteA2[9:0];
	initial begin
		for(int i=0;i<10;i++)begin
			byteA1[i]=$urandom_range(20,30);
			byteA2[i]=$urandom_range(20,30);
		end
		$display("byteA1=%p",byteA1);
		$display("byteA2=%p",byteA2);
		$display("=====================================================");
		//Array comparision
		$display("Array compare method");
		if(byteA1==byteA2)$display("Array are same");
		else $display("Array are not same");
		$display("====================================================");
		//array copy
		byteA2=byteA1;
		$display("Array copy method");
		$display("byteA1=%p",byteA1);
		$display("byteA2=%p",byteA2);
	end
endmodule

/*
# byteA1='{25, 25, 30, 24, 29, 26, 23, 25, 28, 27}
# byteA2='{23, 22, 30, 22, 23, 23, 30, 29, 23, 30}
# =====================================================
# Array compare method
# Array are not same
# ====================================================
# Array copy method
# byteA1='{25, 25, 30, 24, 29, 26, 23, 25, 28, 27}
# byteA2='{25, 25, 30, 24, 29, 26, 23, 25, 28, 27}
*/

module top2();
	string strA[10];
	string strB[9:0];
	initial begin
		for(int i=1;i<=10;i++)begin
			$sformat(strA[i-1],"str%0d",i);
			$sformat(strB[i-1],"str%0d",i);
		end
		$display("strA=%p",strA);
		$display("strB=%p",strB);
		for(int i=1;i<=10;i++)begin
			if(strA[i]==strB[i]) $display("match");
			else $display("mismatch");
		end
	end
endmodule
/*
# strA='{"str1", "str2", "str3", "str4", "str5", "str6", "str7", "str8", "str9", "str10"}
# strB='{"str10", "str9", "str8", "str7", "str6", "str5", "str4", "str3", "str2", "str1"}
# match
# match
# match
# match
# match
# match
# match
# match
# match
# match
*/

module top3();
	string name1,name2,name3;
	initial begin
		name2="sv";
		name3="training";
		name1={name2,name3};
		$display("name1=%s",name1);
		name1={name2," ",name3};
		$display("name1=%s",name1);
		name1={name2,"\n",name3};
		$display("name1=%s",name1);

	end
endmodule
/*
# name1=svtraining
# name1=sv training
# name1=sv
# training
*/
