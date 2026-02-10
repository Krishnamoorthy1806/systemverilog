//polymorphism part 2
class bikes;
	virtual function bike_brand();
		$display("Bike brand");
	endfunction
	virtual task features();
		$display("Model & Engine capacity");
	endtask
endclass

class royal_enfield extends bikes;
	function bike_brand();
		$display("Brand-->Royal Enfield");
	endfunction
	task features();
		$display("Model=Bullet 350\n Engine capacity=349cc");
	endtask
endclass

class yamaha extends bikes;
	function bike_brand();
		$display("Brand-->Yamaha");
	endfunction
	task features();
		$display("Model=FZ version 3\n Engine capacity=149cc");
	endtask
endclass

class scooter  extends yamaha;
	function bike_brand();
		$display("Brand-->Yamaha(scooter)");
	endfunction
	task features();
		$display("Model=Fascino 125 Fi\n Engine capacity=125cc");
	endtask
endclass

module top;
	bikes bike;
	royal_enfield r1;
	yamaha y1;
	scooter s1;
	initial begin
		r1=new();
		y1=new();
		s1=new();
		bike=r1;
		bike.bike_brand();
		bike.features();
		bike=y1;
		bike.bike_brand();
		bike.features();
		y1=s1;
		y1.bike_brand();
		y1.features();
	end
endmodule

//# Brand-->Royal Enfield
//# Model=Bullet 350
//#  Engine capacity=349cc
//# Brand-->Yamaha
//# Model=FZ version 3
//#  Engine capacity=149cc
//# Brand-->Yamaha(scooter)
//# Model=Fascino 125 Fi
//#  Engine capacity=125cc
