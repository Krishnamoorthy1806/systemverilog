//file reading system task
module top();
	real realA[];
	int val;
	initial begin
		realA=new[30];
		for(int i=0;i<30;i++)begin
			val=$urandom_range(1000,2000);
			realA[i]=val/100.0;
			$display("%0.2f",realA[i]);
		end
	end
	int fd;
	string str;
	real r,max,min,sum,avg;
	int n;
	initial begin
		max=0;
		min=40.0;
		fd=$fopen("text.txt","r");
		while($fgets(str,fd))begin
			r=str.atoreal();
			if(r<min) min=r;
			if(r>max) max=r;
			sum=sum+r;
			n++;
		end
		$fclose(fd);
		avg=sum/n;
		$display("max=%f",max);
		$display("min=%f",min);
		$display("sum=%f",sum);
		$display("avg=%f",avg);
		$display("num=%0d",n);
	end
endmodule

/*
# 12.71
# 16.37
# 10.52
# 19.27
# 17.31
# 19.88
# 11.68
# 18.79
# 12.59
# 10.80
# 13.17
# 17.84
# 15.87
# 13.32
# 16.92
# 14.50
# 14.67
# 10.24
# 17.86
# 16.63
# 12.21
# 18.46
# 11.90
# 10.14
# 10.31
# 17.29
# 14.60
# 11.25
# 14.29
# 18.15
# max=19.880000
# min=10.140000
# sum=439.540000
# avg=14.651333
# num=30

*/
