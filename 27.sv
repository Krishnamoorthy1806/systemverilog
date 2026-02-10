//deep copy 
class copy_method;
	int addr;
endclass

class sample;
	bit[3:0]a;
	copy_method copy_inst;
	function deep_copy(copy_method inst);
		copy_inst=new inst;
	endfunction
endclass

module top;
	sample s1,s2;
	initial begin
		s1=new();
		s1.copy_inst.addr=new();
		s1.a=8;
		s1.copy_inst.addr='hff;
		s2=new s1;
		s2.deep_copy(s1.copy_inst);
		$display("s1.a=%0d",s1.a);
		$display("s2.a=%0d",s2.a);
		$display("s1.copy_inst.addr=%0h",s1.copy_inst.addr);
		$display("s2.copy_inst.addr=%0h",s2.copy_inst.addr);
		s2.a=2;
		s2.copy_inst.addr='hf1;
		$display("s1.a=%0d",s1.a);
		$display("s2.a=%0d",s2.a);
		$display("s1.copy_inst.addr=%0h",s1.copy_inst.addr);
		$display("s2.copy_inst.addr=%0h",s2.copy_inst.addr);
	end

endmodule

//# s1.a=8
//# s2.a=8
//# s1.copy_inst.addr=ff
//# s2.copy_inst.addr=ff
//# s1.a=8
//# s2.a=2
//# s1.copy_inst.addr=ff
//# s2.copy_inst.addr=f1
