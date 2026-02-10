//dynamic array example
module top();
	int intA[];//dynamic array
	int intB[10];//static array
	initial begin
		intA=new[10];
		for(int i=9;i>=0;i--)begin
			intA[i]=$urandom_range(20,30);
			intB[i]=$urandom_range(20,30);
			$display("intA[%0d]=%0d || intB[%0d]=%0d ",i,intA[i],i,intB[i]);
		end
		$display("---------------------------------------------------------------------");
		$display("-----------------------compare method-------------------------------");
		if(intA==intB)$display("Array are same");
		else $display("Array are not same");
		$display("---------------------------------------------------------------------");
		$display("-----------------------copy method----------------------------------");
		intA=intB;
		$display("intA=%p",intA);
		$display("intB=%p",intB);
	end
endmodule

/*
# intA[9]=27 || intB[9]=30 
# intA[8]=28 || intB[8]=23 
# intA[7]=25 || intB[7]=29 
# intA[6]=23 || intB[6]=30 
# intA[5]=26 || intB[5]=23 
# intA[4]=29 || intB[4]=23 
# intA[3]=24 || intB[3]=22 
# intA[2]=30 || intB[2]=30 
# intA[1]=25 || intB[1]=22 
# intA[0]=25 || intB[0]=23 
# ---------------------------------------------------------------------
# -----------------------compare method-------------------------------
# Array are not same
# ---------------------------------------------------------------------
# -----------------------copy method----------------------------------
# intA='{23, 22, 30, 22, 23, 23, 30, 29, 23, 30}
# intB='{23, 22, 30, 22, 23, 23, 30, 29, 23, 30}
*/
