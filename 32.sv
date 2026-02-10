//example of virtual class
virtual class bikes;
	virtual function bike_brand();
	endfunction
	virtual task features();
		string model;
		int engine_capacity;
	endtask
endclass

class royal_enfield extends bikes;
	function bike_brand();
		$display("Brand-->Royal Enfield");
	endfunction

	task features();
		$display("Model=Bullet 350\n Engine capacity =349cc");
	endtask
endclass

class yamaha extends bikes;
	function bike_brand();
		$display("Brand-->Yamaha");
	endfunction

	task features();
		$display("Model=FZ version 3\n Engine capacity =149cc");
	endtask
endclass

module top;
	initial begin
		royal_enfield r1=new();
		yamaha y1=new();
		r1.bike_brand();
		r1.features();
		y1.bike_brand();
		y1.features();
	end
endmodule

//# Brand-->Royal Enfield
//# Model=Bullet 350
//#  Engine capacity =349cc
//# Brand-->Yamaha
//# Model=FZ version 3
//#  Engine capacity =149cc
