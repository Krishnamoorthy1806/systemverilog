//-->Multidimentional array example using forloop
module top();
	integer i,j,k;
	reg[3:0][3:0]MDA[3:0][3:0];
	initial begin
		for(i=0;i<4;i=i+1)begin
			for(j=0;j<4;j=j+1)begin
				for(k=0;k<4;k=k+1)begin
					MDA[i][j][k]=$random;
					//$display("MDA[%0d][%0d][%0d]=%0d",i,j,k,MDA[i][j][k]);
				end
			end
		end
		$display("MDA=%p",MDA);
		$display("\nMDA=%p",MDA[2]);
		$display("\nMDA=%p",MDA[2][2]);
		$display("\nMDA=%p",MDA[2][2][2]);
		$display("\nMDA=%p",MDA[2][2][2][2]);
	end
endmodule

/*
# MDA='{'{'{1, 11, 10, 12}, '{14, 6, 6, 11}, '{9, 8, 8, 1}, '{10, 2, 12, 10}}, 
		'{'{10, 3, 15, 13}, '{14, 2, 5, 11}, '{3, 13, 3, 6}, '{13, 10, 0, 0}},
		'{'{10, 3, 5, 13}, '{13, 12, 5, 8}, '{14, 2, 15, 2}, '{7, 5, 10, 5}}, 
		'{'{6, 9, 12, 13}, '{13, 6, 13, 1}, '{2, 5, 13, 13}, '{3, 9, 1, 4}}}
# 
# MDA='{'{10, 3, 15, 13}, '{14, 2, 5, 11}, '{3, 13, 3, 6}, '{13, 10, 0, 0}}
# 
# MDA='{14, 2, 5, 11}
# 
# MDA=2
# 
# MDA=0
*/


module top1();
	integer i,j,k;
	reg[3:0][3:0]MDA[3:0][3:0];
	initial begin
		foreach(MDA[i,j,k])begin
					MDA[i][j][k]=$random;
					//$display("MDA[%0d][%0d][%0d]=%0d",i,j,k,MDA[i][j][k]);
		end
		$display("MDA=%p",MDA);
		$display("\nMDA=%p",MDA[2]);
		$display("\nMDA=%p",MDA[2][2]);
		$display("\nMDA=%p",MDA[2][2][2]);
		$display("\nMDA=%p",MDA[2][2][2][2]);
	end
endmodule
/*
 MDA='	{'{'{4, 1, 9, 3}, '{13, 13, 5, 2}, '{1, 13, 6, 13}, '{13, 12, 9, 6}},
 		'{'{5, 10, 5, 7}, '{2, 15, 2, 14}, '{8, 5, 12, 13}, '{13, 5, 3, 10}},
		'{'{0, 0, 10, 13}, '{6, 3, 13, 3}, '{11, 5, 2, 14}, '{13, 15, 3, 10}}, 
		'{'{10, 12, 2, 10}, '{1, 8, 8, 9}, '{11, 6, 6, 14}, '{12, 10, 11, 1}}}
# 
# MDA='{'{5, 10, 5, 7}, '{2, 15, 2, 14}, '{8, 5, 12, 13}, '{13, 5, 3, 10}}
# 
# MDA='{2, 15, 2, 14}
# 
# MDA=15
# 
# MDA=1

*/
