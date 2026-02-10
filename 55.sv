//parameterized class
//parameterized by type
class packet#(parameter type T=int);
	T items[50];
	int i=0;
	function void push(input T val);
		if(i<50)begin
			items[i]=val;
			$display("push into items[%0d]=%1.2f",i,val);
			i++;
		end else begin
			$display("container overflow cannot push %1.2f",val);
		end
	endfunction

	function T pop();
		T popped_val;
		if(i>0)begin
			i--;
			popped_val=items[i];
			$display("pop from items[%0d]=%1.2f",i,popped_val);
			return popped_val;
		end else begin
			$display("container underflow cannot pop");
			return 0;
		end
	endfunction
endclass

module top;
	packet int_p1;
	packet #(bit[2:0])bit_p2;
	packet #(real) real_p3;
	initial begin
		int_p1=new();
		bit_p2=new();
		real_p3=new();
		int_p1.push(15);
		bit_p2.push(3);
		real_p3.push(5.13);
		$display("popped_value(int_p1)=%1.2f",int_p1.pop());
		$display("popped_value(bit_p2)=%1.2f",bit_p2.pop());
		$display("popped_value(real_p3)=%1.2f",real_p3.pop());
	end
endmodule

//# push into items[0]=15.00
//# push into items[0]=3.00
//# push into items[0]=5.13
//# pop from items[0]=15.00
//# popped_value(int_p1)=15.00
//# pop from items[0]=3.00
//# popped_value(bit_p2)=3.00
//# pop from items[0]=5.13
//# popped_value(real_p3)=5.13
