//parameterized class
//1)parameterized by value
class packet#(parameter WIDTH=4);//without parameter also used like #(WIDTH=4)
	bit[WIDTH-1:0]data;
	function void display();
		$display("data=%0h",data);
	endfunction
endclass

module top;
	packet p4;
	packet #(8) p8;//type of parameter overidden
	packet #(.WIDTH(16)) p16;//another type of parameter overidden
	initial begin
		p4=new();
		p8=new();
		p16=new();
		p4.data=15;
		p4.display();
		p8.data=255;
		p8.display();
		p16.data=256;
		p16.display();
	end
endmodule

//# data=f
//# data=ff
//# data=100
