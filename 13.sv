//difference between [7:2] and [2:7] in foreach(it goes from msb towards lsb)
module top();
	int intA[7:0];
	int intB[0:7];
	int intC[8];
	initial begin
		foreach(intA[i])begin
			intA[i]=i*5;
			$display("intA[%0d]=%0d",i,intA[i]);
		end
		foreach(intB[i])begin
			intB[i]=i*10;
			$display("intB[%0d]=%0d",i,intB[i]);
		end
		foreach(intC[i])begin
			intC[i]=i*15;
			$display("intC[%0d]=%0d",i,intC[i]);
		end
	end
endmodule

/*
# intA[7]=35
# intA[6]=30
# intA[5]=25
# intA[4]=20
# intA[3]=15
# intA[2]=10

# intB[2]=20
# intB[3]=30
# intB[4]=40
# intB[5]=50
# intB[6]=60
# intB[7]=70

# intA[7]=35
# intA[6]=30
# intA[5]=25
# intA[4]=20
# intA[3]=15
# intA[2]=10
# intA[1]=5
# intA[0]=0

# intB[0]=0
# intB[1]=10
# intB[2]=20
# intB[3]=30
# intB[4]=40
# intB[5]=50
# intB[6]=60
# intB[7]=70

# intC[0]=0
# intC[1]=15
# intC[2]=30
# intC[3]=45
# intC[4]=60
# intC[5]=75
# intC[6]=90
# intC[7]=105

*/
