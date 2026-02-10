//illegal copy of arrays (size ,datatype,state,and signed should be match)
/*module top();
	int intA[10];
	int intB[15];
	int unsigned intA1[10];
	integer intA2[10];
	int intDA[];
	string strA[10];
	initial begin
		foreach(intA[i])begin
			intA[i]=(i+1)*5;
		end
		$display("intA=%p",intA);
		//intDA=new[5];
		intB=intA;
		$display("intB=%p",intB);
		/*intA1=intA;
		$display("intA=%p",intA);
		$display("intA1=%p",intA1);
		intA2=intA;
		$display("intA=%p",intA);
		$display("intA2=%p",intA2);
		strA=intA;
		$display("intA=%p",intA);
		$display("strA=%p",strA);
	end
endmodule*/

/*
# ** Error (suppressible): 15.sv(15): (vlog-7034) Array assignment or comparison to type 'int $[0:14]' from type 'int $[0:9]':  Array widths (15, 10) don't match

# ** Error (suppressible): 15.sv(14): (vlog-7034) Array assignment or comparison to type 'int unsigned $[0:9]' from type 'int $[0:9]':  Elements must both be signed or both be unsigned.

# ** Error (suppressible): 15.sv(18): (vlog-7034) Array assignment or comparison to type 'integer $[0:9]' from type 'int $[0:9]':  Elements must both be 2-state or both be 4-state.

# ** Error: 15.sv(22): (vlog-13216) Illegal assignment to type 'string $[0:9]' from type 'int $[0:9]': Arrays have different dimensions or elements.

*/
module top1();
	int intA[-3:2];
	int intC[7:2];
	initial begin
		intC='{1,2,3,4,5,6};
		intA=intC;
		intA[0]=10;
		if(intA==intC)$display("Both array matching");
		else $display("Both array not matching");
	end
endmodule

//# Both array not matching

