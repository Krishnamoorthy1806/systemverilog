//reading a text file
module top();
	int fd;
	string str;
	real r;
	initial begin
		fd=$fopen("text.txt","r");
		while($fgets(str,fd))begin
			r=str.atoreal();
			$display("r=%f",r);
		end
		$fclose(fd);
	end
endmodule

//# r=123.000000
//# r=345.000000
//# r=223.000000
//# r=4454.000000
//# r=5435.000000
//# r=54546.000000
//# r=443.000000
//# r=323.000000
//# r=342.000000
//# r=342.000000
//# r=33.000000
//# r=2234.000000
//# r=342.000000
//# r=342.000000
//# r=32342.000000
