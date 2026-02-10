//-->Example of static Array
module top1();
	bit a[3:0];
	bit [3:0] def_a[4]='{default:4'h8};
	bit [3:0] def_b[3:0]='{4{1}};
	initial begin
		foreach(a[i])begin
			$display("Default value of a[%0d]=%0d",i,a[i]);
		end
		foreach(def_a[i])begin
			$display("Default value of def_a[%0d]=%0d",i,def_a[i]);
		end
		foreach(def_b[i])begin
			$display("Default value of def_b[%0d]=%0d",i,def_b[i]);
		end
	end
endmodule

/*op:-
# Default value of a[3]=0
# Default value of a[2]=0
# Default value of a[1]=0
# Default value of a[0]=0
# Default value of def_a[0]=8
# Default value of def_a[1]=8
# Default value of def_a[2]=8
# Default value of def_a[3]=8
# Default value of def_b[3]=1
# Default value of def_b[2]=1
# Default value of def_b[1]=1
# Default value of def_b[0]=1
*/
//-->Example 2
module top2();
	int arr_1[5]='{1,2,3,4,5};
	int arr_2[2:0][3:0];
	initial begin
		arr_2='{{1,10,100,1000},{2,20,200,2000},{3,30,300,3000}};
		foreach(arr_1[i])begin
			$display("arr_1[%0d]=%0d",i,arr_1[i]);
		end
		foreach(arr_2[i,j])begin
			$display("arr_2[%0d][%0d]=%0d",i,j,arr_2[i][j]);
		end
	end
endmodule

/*op:-
# arr_1[0]=1
# arr_1[1]=2
# arr_1[2]=3
# arr_1[3]=4
# arr_1[4]=5
# arr_2[2][3]=1
# arr_2[2][2]=10
# arr_2[2][1]=100
# arr_2[2][0]=1000
# arr_2[1][3]=2
# arr_2[1][2]=20
# arr_2[1][1]=200
# arr_2[1][0]=2000
# arr_2[0][3]=3
# arr_2[0][2]=30
# arr_2[0][1]=300
# arr_2[0][0]=3000
*/
