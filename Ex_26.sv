//Types of function in sv
module top();
	int p,q,r;
	//function with arguments and without return type
	function void sum1(input integer a,b,output integer c);
		$display("function with arguments and without return type");
		c=a+b;
	endfunction

	//function with arguments and with return type
	function integer sum2(input integer a,b);
		$display("function with arguments and with return type");
		sum2=a+b;
	endfunction

	//function without arguments and with return type
	function integer sum3();
		$display("function without arguments and with return type");
		return p+q;
	endfunction

	//function without arguments and without return type
	function void sum4();
		$display("function without arguments and without return type");
		 r=p+q;
	endfunction

	initial begin
		p=100;
		q=200;
		sum1(p,q,r);
		$display("P=%0d Q=%0d || R=%0d",p,q,r);
		$display("--------------------------------------------------");
		p=150;
		q=300;
		r=sum2(p,q);
		$display("P=%0d Q=%0d || R=%0d",p,q,r);
		$display("--------------------------------------------------");
		p=50;
		q=400;
		r=sum3();
		$display("P=%0d Q=%0d || R=%0d",p,q,r);
		$display("--------------------------------------------------");
		p=150;
		q=500;
		sum4();
		$display("P=%0d Q=%0d || R=%0d",p,q,r);
		$display("--------------------------------------------------");
	end
endmodule

/*
# function with arguments and without return type
# P=100 Q=200 || R=300
# --------------------------------------------------
# function with arguments and with return type
# P=150 Q=300 || R=450
# --------------------------------------------------
# function without arguments and with return type
# P=50 Q=400 || R=450
# --------------------------------------------------
# function without arguments and without return type
# P=150 Q=500 || R=650
# --------------------------------------------------
*/
