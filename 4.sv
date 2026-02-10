//string array
module top();
	string strA[10];
	string strB[9:0];
	string strC[0:9];
	initial begin
		for(int i=1;i<=10;i++)begin
			$sformat(strA[i-1],"str%0d",i);
			$sformat(strB[i-1],"str%0d",i);
			$sformat(strC[i],"str%0d",i);
		end
		$display("strA=%p",strA);
		$display("strB=%p",strB);
		$display("strC=%p",strC);
		$display("compare of strA and strB");
		for(int i=1;i<=10;i++)begin
			if(strA[i]==strB[i])$display("match");
			else $display("mismatch");
		end
		$display("compare of strA and strC");
		for(int i=1;i<=10;i++)begin
			if(strA[i]==strC[i])$display("match");
			else $display("mismatch");
		end
	end
endmodule

/*
# strA='{"str1", "str2", "str3", "str4", "str5", "str6", "str7", "str8", "str9", "str10"}
# strB='{"str10", "str9", "str8", "str7", "str6", "str5", "str4", "str3", "str2", "str1"}
# strC='{"", "str1", "str2", "str3", "str4", "str5", "str6", "str7", "str8", "str9"}
# compare of strA and strB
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
# compare of strA and strC
# mismatch
# mismatch
# mismatch
# mismatch
# mismatch
# mismatch
# mismatch
# mismatch
# mismatch
# match
*/
