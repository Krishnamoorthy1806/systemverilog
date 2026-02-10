//shallow copy
/*
class copy_method;
	int addr;
endclass

class sample;
	bit[3:0]a;
	copy_method copy_inst;
endclass

module top;
	sample s1,s2;
	initial begin
		s1=new();
		s1.copy_inst=new();
		s1.a=8;
		s1.copy_inst.addr='hff;
		s2=new s1;
		$display("value of s1.a=%0d and s1.copy_inst.addr=%0h",s1.a,s1.copy_inst.addr);
		$display("value of s2.a=%0d and s2.copy_inst.addr=%0h",s2.a,s2.copy_inst.addr);
		s2.a=2;
		s2.copy_inst.addr='hf1;
		$display("value of s1.a=%0d and s1.copy_inst.addr=%0h",s1.a,s1.copy_inst.addr);
		$display("value of s2.a=%0d and s2.copy_inst.addr=%0h",s2.a,s2.copy_inst.addr);
	end
endmodule
*/
//# value of s1.a=8 and s1.copy_inst.addr=ff
//# value of s2.a=8 and s2.copy_inst.addr=ff
//# value of s1.a=8 and s1.copy_inst.addr=f1
//# value of s2.a=2 and s2.copy_inst.addr=f1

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
		s1.copy_inst=new();
		s1.a=8;
		s1.copy_inst.addr='hff;
		s2=new s1;
		s2.deep_copy(s1.copy_inst);
		$display("value of s1.a=%0d and s1.copy_inst.addr=%0h",s1.a,s1.copy_inst.addr);
		$display("value of s2.a=%0d and s2.copy_inst.addr=%0h",s2.a,s2.copy_inst.addr);
		s2.a=2;
		s2.copy_inst.addr='hf1;
		$display("value of s1.a=%0d and s1.copy_inst.addr=%0h",s1.a,s1.copy_inst.addr);
		$display("value of s2.a=%0d and s2.copy_inst.addr=%0h",s2.a,s2.copy_inst.addr);
	end
endmodule

//# value of s1.a=8 and s1.copy_inst.addr=ff
//# value of s2.a=8 and s2.copy_inst.addr=ff
//# value of s1.a=8 and s1.copy_inst.addr=ff
//# value of s2.a=2 and s2.copy_inst.addr=f1
