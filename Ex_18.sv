//consider a dynamic array of size 10 and assign random value in the range of 10 to 20 and assign new size to dynamic array 20 and maintain the same values in first 10 location and assign new values in the range of 100 to 150 in remaining location

module top();
	int dyn_arr1[];
	initial begin
		dyn_arr1=new[10];
		for(int i=0;i<10;i++)begin
			dyn_arr1[i]=$urandom_range(10,20);
		end
		$display("dyn_arr1=%p",dyn_arr1);
		dyn_arr1=new[20](dyn_arr1);
		$display("dyn_arr1=%p",dyn_arr1);
		for(int i=10;i<20;i++)begin
			dyn_arr1[i]=$urandom_range(100,150);
		end
		$display("dyn_arr1=%p",dyn_arr1);

	end
endmodule

/*
# dyn_arr1='{17, 20, 18, 13, 15, 19, 13, 20, 16, 13}
# dyn_arr1='{17, 20, 18, 13, 15, 19, 13, 20, 16, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
# dyn_arr1='{17, 20, 18, 13, 15, 19, 13, 20, 16, 13, 145, 123, 121, 118, 133, 123, 109, 141, 144, 116}


*/
