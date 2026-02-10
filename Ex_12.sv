module top();
	int intA[9:0];
	int a;
	initial begin
		for(int i=0;i<10;)begin
			a=$urandom_range(10,100);
			if(a%5==0)begin
				if(a%2==0 && i%2!=0) begin
					intA[i]=a;
					i++;
				end
				else if(a%2!=0 && i%2==0)begin
					intA[i]=a;
					i++;
				end
			end
		end
		$display("intA=%p",intA);
	end
endmodule
//# intA='{80, 45, 100, 75, 30, 85, 70, 45, 100, 65}
