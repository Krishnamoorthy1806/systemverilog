//class assignment only handles are copied not properties or methods
class sample;
	int addr;
endclass

module top;
	sample s1,s2;
	initial begin
		s1=new();
		s1.addr=8;
		s2=s1;
		$display("addr=%0d",s1.addr);
		$display("addr=%0d",s2.addr);
		s2.addr=2;
		$display("addr=%0d",s1.addr);
		$display("addr=%0d",s2.addr);
	end
endmodule

//# addr=8
//# addr=8
//# addr=2
//# addr=2
