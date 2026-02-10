//consider a dynamic array of size 10 and assign random value in the range of 10 to 20 and assigining reverse order in the values
module top();	
	int dyn_arr1[];
	int dyn_arr2[];
	int st_loc,end_loc,temp;
	initial begin
		dyn_arr1=new[10];
		for(int i=0;i<10;i++)begin
			dyn_arr1[i]=$urandom_range(10,20);
		end
		$display("dyn_arr1=%p",dyn_arr1);
		//type 1
		dyn_arr2=dyn_arr1;
		foreach(dyn_arr1[i]) dyn_arr1[i]=dyn_arr2[dyn_arr1.size()-1-i];
		//type 2
		
		/*st_loc=0;
		end_loc=9;
		while(st_loc<end_loc)begin
			temp=dyn_arr1[st_loc];
			dyn_arr1[st_loc]=dyn_arr1[end_loc];
			dyn_arr1[end_loc]=temp;
			st_loc++;
			end_loc--;
		end*/
		$display("After reversing of the dynamic Array");
		$display("dyn_arr1=%p",dyn_arr1);
	end
endmodule

/*
# dyn_arr1='{17, 20, 18, 13, 15, 19, 13, 20, 16, 13}
# After reversing of the dynamic Array
# dyn_arr1='{13, 16, 20, 13, 19, 15, 13, 18, 20, 17}
*/

