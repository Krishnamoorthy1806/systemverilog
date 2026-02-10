//mailbox example
module top();
	mailbox mbox;
	int a;
	initial begin
		mbox=new();
		mbox.put(105);
		mbox.put(200);
		mbox.put(400);
		$display("size=%0d",mbox.num());
		mbox.get(a);
		$display("1st num=%0d",a);
		mbox.get(a);
		$display("2nd num=%0d",a);
		mbox.get(a);
		$display("3rd num=%0d",a);
	end
endmodule
/*
# size=3
# 1st num=105
# 2nd num=200
# 3rd num=400
*/
