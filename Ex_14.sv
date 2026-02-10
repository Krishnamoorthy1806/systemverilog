//-->generate even number of unique random array
module top1();
	int intA[9:0];
	int val;
	reg exist_f;
	initial begin
		for(int i=0;i<10;)begin
			val=$urandom_range(10,20);
			exist_f=0;
			if(val%2==0)begin
				for(int j=0;j<i;j++)begin
					if(val==intA[j])begin
						exist_f=1;
						j=i;
					end
				end
			end
			if(exist_f==0)begin
				intA[i]=val;
				i++;
			end
		end
		$display("intA=%p",intA);
	end
endmodule


//-->consider an array of size 10 assign even values in the range of 10 to 20 at even positions and assign odd values in the range of 40 to 50 at odd positions

module top2();
	int intA[9:0];
	int val_1,val_2;
	initial begin
		for(int i=0;i<10;)begin
			val_1=$urandom_range(10,20);
			val_2=$urandom_range(40,50);
			if(val_1%2==0 && i%2==0)begin
				intA[i]=val_1;
				i++;
			end
			if(val_2%2!=0 && i%2!=0)begin
				intA[i]=val_2;
				i++;
			end
		end
		$display("intA=%p",intA);
	end
endmodule


