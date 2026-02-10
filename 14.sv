//dynamic array and its function
module top();
	int intDA[],intDA1[];
	initial begin
		intDA=new[10];
		foreach(intDA[i]) intDA[i]=(i+1)*5;
		$display("intDA=%p",intDA);
		intDA=new[20](intDA);//increasing array size and preserve existing elements
		$display("intDA=%p",intDA);
		intDA=new[5](intDA);//decreasing array size and preserve existing elements
		$display("intDA=%p",intDA);
		//size of the array
		$display("size of the array is %0d",intDA.size());
		//deleting the array
		intDA.delete();
		$display("intDA=%p",intDA);
		$display("size of the array is %0d",intDA.size());
		$display("--------------------------------------------------------");
		intDA=new[10];
		intDA1=new[10];
		foreach(intDA[i]) intDA[i]=(i+1)*5;
		intDA1=intDA;
		$display("intDA=%p",intDA);
		$display("insert 100 at 5 th index of the array intDA");
		intDA=new[11];
		foreach(intDA[i])begin
			if(i<5)intDA[i]=intDA1[i];
			else if (i==5)intDA[i]=100;
			else intDA[i]=intDA1[i-1];
		end
		$display("intDA=%p",intDA);
		$display("--------------------------------------------------------");
		$display("intDA=%p",intDA);
		$display("delete element at 6th index of the array intDA");
		intDA=new[9];
		foreach(intDA[i])begin
			if(i<6)intDA[i]=intDA1[i];
			else intDA[i]=intDA1[i+1];
		end
		$display("intDA=%p",intDA);
		$display("--------------------------------------------------------");
		$display("intDA=%p",intDA);
		$display("reverse all the elements in the dynamic array intDA");
		intDA=new[10];
		foreach(intDA[i])begin
			intDA[i]=intDA1[intDA1.size()-1-i];
		end
		$display("intDA=%p",intDA);

	end
endmodule
/*
# intDA='{5, 10, 15, 20, 25, 30, 35, 40, 45, 50}
# intDA='{5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
# intDA='{5, 10, 15, 20, 25}
# size of the array is 5
# intDA='{}
# size of the array is 0
# --------------------------------------------------------
# intDA='{5, 10, 15, 20, 25, 30, 35, 40, 45, 50}
# insert 100 at 5 th index of the array intDA
# intDA='{5, 10, 15, 20, 25, 100, 30, 35, 40, 45, 50}
# --------------------------------------------------------
# intDA='{5, 10, 15, 20, 25, 100, 30, 35, 40, 45, 50}
# delete element at 6th index of the array intDA
# intDA='{5, 10, 15, 20, 25, 30, 40, 45, 50}
# --------------------------------------------------------
# intDA='{5, 10, 15, 20, 25, 30, 40, 45, 50}
# reverse all the elements in the dynamic array intDA
# intDA='{50, 45, 40, 35, 30, 25, 20, 15, 10, 5}
*/
