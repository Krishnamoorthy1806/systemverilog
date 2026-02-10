//static array example
module top();
	byte byteA[10];
	byte byteB[10];
	initial begin
		for(int i=9;i>=0;i--)begin
			byteA[i]=$urandom_range(20,30);
			byteB[i]=$urandom_range(20,30);
			$display("byteA[%0d]=%0d || byteB[%0d]=%0d ",i,byteA[i],i,byteB[i]);
		end
		$display("---------------------------------------------------------------------");
		$display("-----------------------compare method-------------------------------");
		if(byteA==byteB)$display("Array are same");
		else $display("Array are not same");
		$display("---------------------------------------------------------------------");
		$display("-----------------------copy method----------------------------------");
		byteA=byteB;
		$display("byteA=%p",byteA);
		$display("byteB=%p",byteB);
	end
endmodule

/*
# byteA[9]=27 || byteB[9]=30 
# byteA[8]=28 || byteB[8]=23 
# byteA[7]=25 || byteB[7]=29 
# byteA[6]=23 || byteB[6]=30 
# byteA[5]=26 || byteB[5]=23 
# byteA[4]=29 || byteB[4]=23 
# byteA[3]=24 || byteB[3]=22 
# byteA[2]=30 || byteB[2]=30 
# byteA[1]=25 || byteB[1]=22 
# byteA[0]=25 || byteB[0]=23 
# ---------------------------------------------------------------------
# -----------------------compare method-------------------------------
# Array are not same
# ---------------------------------------------------------------------
# -----------------------copy method----------------------------------
# byteA='{23, 22, 30, 22, 23, 23, 30, 29, 23, 30}
# byteB='{23, 22, 30, 22, 23, 23, 30, 29, 23, 30}
*/
