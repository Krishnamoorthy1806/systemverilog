//extern or outof block method
class bike;
	string model;
	int engine_capacity;
	extern function void display;
	extern task features(string model,int engine_capacity);
endclass

function void bike::display();
	$display("Brand-->Yamaha");
endfunction

task bike::features(string model,int engine_capacity);
	this.model=model;
	this.engine_capacity=engine_capacity;
	$display("Model=%s\n Engine_capacity=%0d_cc",model,engine_capacity);
endtask

module top;
	bike b1;
	initial begin
		b1=new();
		b1.display();
		b1.features("Fz version 3",149);
	end
endmodule

//# Brand-->Yamaha
//# Model=Fz version 3
//#  Engine_capacity=149_cc
