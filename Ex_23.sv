//Associative  array example
module top();
	int ass[string];
	string str;
	int i;
	initial begin
		repeat(10)begin
			i=$urandom_range(65,90);
			str=string'(i);
			ass[str]=$urandom_range(100,200);
			$display("ass[%s]=%0d",str,ass[str]);
		end
		$display("ass=%p",ass);
		$display("num=%0d",ass.num());
	end
endmodule
/*
# ass[Y]=188
# ass[A]=167
# ass[Q]=182
# ass[M]=127
# ass[Z]=130
# ass[S]=106
# ass[P]=120
# ass[D]=101
# ass[M]=197
# ass[T]=200
# ass='{"A":167, "D":101, "M":197, "P":120, "Q":182, "S":106, "T":200, "Y":188, "Z":130 }
# num=9

*/

