//fifo & lifo behavior in queue
module top();
	int que[$];
	int value;
	initial begin
		$display("-------------FIFO_BEHAVIOR---------------------------");
		repeat(10)begin
			value=$urandom_range(10,50);
			que.push_front(value);
			$display("que=%p",que);
		end
		repeat(10)begin
			value=que.pop_back();
			$display("que=%p",que);
		end
		$display("-------------LIFO_BEHAVIOR---------------------------");
		repeat(10)begin
			value=$urandom_range(10,50);
			que.push_back(value);
			$display("que=%p",que);
		end
		repeat(10)begin
			value=que.pop_back();
			$display("que=%p",que);
		end
	end
endmodule
