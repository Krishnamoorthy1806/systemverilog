//consider a dynamic array of size 10 and assign random value in the range of 10 to 20 and delete the 5th location data
module top();	
	int dyn_arr1[];
	int dyn_arr2[];
	initial begin
		dyn_arr1=new[10];
		for(int i=0;i<10;i++)begin
			dyn_arr1[i]=$urandom_range(10,20);
		end
		$display("dyn_arr1=%p",dyn_arr1);
		dyn_arr2=dyn_arr1;
		$display("dyn_arr2=%p",dyn_arr2);
		dyn_arr1=new[9];
		for(int i=0;i<9;i++)begin
			if(i<5)dyn_arr1[i]=dyn_arr2[i];
			else dyn_arr1[i]=dyn_arr2[i+1];
		end
		$display("After deleting 5th index location data");
		$display("dyn_arr1=%p",dyn_arr1);

	end
endmodule

/*
# dyn_arr1='{17, 20, 18, 13, 15, 19, 13, 20, 16, 13}
# dyn_arr2='{17, 20, 18, 13, 15, 19, 13, 20, 16, 13}
# After deleting 5th index location data
# dyn_arr1='{17, 20, 18, 13, 15, 13, 20, 16, 13}
*/
