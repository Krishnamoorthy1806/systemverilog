//mailbox connection between two classes
mailbox mbox=new();//global declaration
class transmitter;
	int a;
	task run();
		repeat(5)begin
			a=$urandom_range(10,20);
			mbox.put(a);
			$display("mbox=%p",mbox);
		end
	endtask
endclass
class receiver;
	int b;
	task run();
		repeat(5)begin
			mbox.get(b);
			$display("mbox=%p",mbox);
		end
	endtask
endclass

module top;
	transmitter t1;
	receiver r1;
	initial begin
		t1=new();
		r1=new();
		t1.run();
		$display("------------------------------------------------------");
		r1.run();
	end
endmodule

//# mbox='{items:'{15}
//# mbox='{items:'{15, 14}, 
//# mbox='{items:'{15, 14, 17}, 
//# mbox='{items:'{15, 14, 17, 10},
//# mbox='{items:'{15, 14, 17, 10, 19},
//# ------------------------------------------------------
//# mbox='{items:'{14, 17, 10, 19}, 
//# mbox='{items:'{17, 10, 19}, 
//# mbox='{items:'{10, 19}, 
//# mbox='{items:'{19}, 
//# mbox='{items:'{},
