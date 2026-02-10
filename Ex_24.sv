//Example of multidimensional array
module top();
	
endmodule

module top();
	int arr[3][3][3][3][3][3];
	initial begin
	foreach(arr[i,j,k,l,m,n])begin
		arr[i][j][k][l][m][n]=$urandom_range(10,20);
		$display("arr[%0d][%0d][%0d][%0d][%0d][%0d]=%0d",i,j,k,l,m,n,arr[i][j][k][l][m][n]);
	end
	$display("arr=%p",arr);
	end
endmodule

