//pre randomize post randomize
class sample;
	randc int a,b;
	function void print();
		$display("value of a=%0d b=%0d",a,b);
	endfunction

	function void pre_randomize();
		a.rand_mode(0);
		c_a.constraint_mode(0);
	endfunction

	function void post_randomize();
		a=500;
	endfunction
	constraint c_a{
			a inside{[100:200]};
	}

	constraint c_b{
			b inside{[100:200]};
	}

endclass

module top;
	sample s1;
	initial begin
		repeat(5)begin
			s1=new();
			s1.randomize();
			s1.print();
		end
	end
endmodule

//# value of a=500 b=141
//# value of a=500 b=159
//# value of a=500 b=107
//# value of a=500 b=103
//# value of a=500 b=121
