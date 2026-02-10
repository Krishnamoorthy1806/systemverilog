//Consider a dynamic array of size 10.Assign random values in the range 20 to 50 and delete elements at even indices.
module top();
	int dyn_arr[];
	int dyn_arr1[];
	initial begin
		dyn_arr=new[10];
		for(int i=0;i<10;i++)begin
			dyn_arr[i]=$urandom_range(20,50);
		end
		$display("dyn_arr=%p",dyn_arr);
		dyn_arr1=dyn_arr;
		$display("dyn_arr1=%p",dyn_arr1);
		dyn_arr=new[5];
		dyn_arr[0]=dyn_arr1[1];
		dyn_arr[1]=dyn_arr1[3];
		dyn_arr[2]=dyn_arr1[5];
		dyn_arr[3]=dyn_arr1[7];
		dyn_arr[4]=dyn_arr1[9];
		$display("dyn_arr=%p",dyn_arr);
	end
endmodule

/*
# dyn_arr='{23, 43, 48, 33, 25, 47, 35, 23, 34, 44}
# dyn_arr1='{23, 43, 48, 33, 25, 47, 35, 23, 34, 44}
# dyn_arr='{43, 33, 47, 23, 44}

*/
