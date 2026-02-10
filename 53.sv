//genric mailbox and parameterized mailbox
module top;
	mailbox mbox1=new(10);//bounded and genric
	mailbox #(real) mbox2=new();//unbounded and parameterized
	real r;
	string str;
	initial begin
		r=3.14;
		str="Vlsi_for_you";
		mbox1.put(r);
		mbox2.put(r);
		mbox1.put(str);
		mbox2.put(str);//# ** Error: (vsim-13216) Illegal assignment to type 'real' from type 'string': Incompatible type in assignment
		$display("mbox1=%p",mbox1);
		$display("mbox2=%p",mbox2);
	end
endmodule

//# mbox1='{items:'{3.14, "Vlsi_for_you"}, 
//# mbox2='{items:'{3.14}, 

