//mailbox and its methods
module top;
	mailbox mbox=new();
	int value,peek;
	initial begin
		//put method
		$display("--------------------------put_method-----------------------");
		repeat(5)begin
			value=$urandom_range(10,20);
			mbox.put(value);
			$display("mbox=%p value=%0d",mbox,value);
		end

		//num_method
		$display("-------------------------num_method-------------------------");
		$display("number of elements present in the mailbox=%0d",mbox.num());

		//get method
		$display("--------------------------get_method-----------------------");
		repeat(5)begin
			mbox.get(value);
			$display("mbox=%p value=%0d",mbox,value);
		end

		//try_put method
		$display("--------------------------try_put_method-----------------------");
		repeat(5)begin
			value=$urandom_range(100,200);
			mbox.try_put(value);
			$display("mbox=%p value=%0d",mbox,value);
		end

		//peep method
		$display("--------------------------peep_method-----------------------");
		mbox.peek(peek);
		$display("value of the first element using peep method =%0d",peek);
		
		//tryz_get method
		$display("--------------------------try_get_method-----------------------");
		repeat(5)begin
			mbox.try_get(value);
			$display("mbox=%p value=%0d",mbox,value);
		end

	end
endmodule

//# --------------------------put_method-----------------------
//# mbox='{items:'{15} value=15
//# mbox='{items:'{15, 14}, value=14
//# mbox='{items:'{15, 14, 17}, value=17
//# mbox='{items:'{15, 14, 17, 10}, value=10
//# mbox='{items:'{15, 14, 17, 10, 19},value=19
//# -------------------------num_method-------------------------
//# number of elements present in the mailbox=5
//# --------------------------get_method-----------------------
//# mbox='{items:'{14, 17, 10, 19}, value=15
//# mbox='{items:'{17, 10, 19}, value=14
//# mbox='{items:'{10, 19},  value=17
//# mbox='{items:'{19}, value=10
//# mbox='{items:'{}, value=19
//# --------------------------try_put_method-----------------------
//# mbox='{items:'{198}, value=198
//# mbox='{items:'{198, 191}, value=191
//# mbox='{items:'{198, 191, 133}, value=133
//# mbox='{items:'{198, 191, 133, 191}, value=191
//# mbox='{items:'{198, 191, 133, 191, 168}, value=168
//# --------------------------peep_method-----------------------
//# value of the first element using peep method =198
//# --------------------------try_get_method-----------------------
//# mbox='{items:'{191, 133, 191, 168}, value=198
//# mbox='{items:'{133, 191, 168}, value=191
//# mbox='{items:'{191, 168}, value=133
//# mbox='{items:'{168},  value=191
//# mbox='{items:'{}, value=168
