//-->Dynamic Array and its methods
module top();
	int dyn_arr[];
	initial begin
		$display("Default size of dynamic array is %0d",dyn_arr.size());
		dyn_arr=new[4];
		dyn_arr='{0,1,2,3};
		$display("\nsize of dynamic array is %0d",dyn_arr.size());
		foreach(dyn_arr[i])
		$display("Dyn_Array[%0d]=%0d",i,dyn_arr[i]);
		dyn_arr=new[7](dyn_arr);
		foreach(dyn_arr[i])
		$display("Dyn_Array[%0d]=%0d",i,dyn_arr[i]);
		dyn_arr=new[9];
		foreach(dyn_arr[i])
		$display("Dyn_Array[%0d]=%0d",i,dyn_arr[i]);
		dyn_arr.delete();
		$display("\nsize of dynamic array is %0d",dyn_arr.size());
	


	end
endmodule

/*OP:-
# Default size of dynamic array is 0
# 
# size of dynamic array is 4
# Dyn_Array[0]=0
# Dyn_Array[1]=1
# Dyn_Array[2]=2
# Dyn_Array[3]=3
# Dyn_Array[0]=0
# Dyn_Array[1]=1
# Dyn_Array[2]=2
# Dyn_Array[3]=3
# Dyn_Array[4]=0
# Dyn_Array[5]=0
# Dyn_Array[6]=0
# Dyn_Array[0]=0
# Dyn_Array[1]=0
# Dyn_Array[2]=0
# Dyn_Array[3]=0
# Dyn_Array[4]=0
# Dyn_Array[5]=0
# Dyn_Array[6]=0
# Dyn_Array[7]=0
# Dyn_Array[8]=0
# 
# size of dynamic array is 0
*/
