//scope resolution operator
//access static properties and static methods from outside the class hierarchy
class bike;
	static string brand="Yamaha";
	static string model;
	static function void display(string m_name);
		model=m_name;
		$display("Model=%s ",model);
	endfunction
endclass

module top;
	bike b1;
	initial begin
		$display("Brand-->%0s",bike::brand);
		bike::display("Fz version 3");
	end
endmodule

//# Brand-->Yamaha
//# Model=Fz version 3 

//access automatic properties and static methods from outside the class hierarchy(it is illegal declaration)
class bike;
	 string brand="Yamaha";
	 string model;
	 function void display(string m_name);
		model=m_name;
		$display("Model=%s ",model);
	endfunction
endclass

module top;
	bike b1;
	initial begin
		$display("Brand-->%0s",bike::brand);
		bike::display("Fz version 3");
	end
endmodule
//** Error: 48.sv(36): (vlog-2889) Illegal to access non-static property 'brand' outside its class scope.
//** Error: 48.sv(37): (vlog-2889) Illegal to access non-static method 'display' outside its class scope.
//** Error: 48.sv(37): Class instance variable required to call non-static method 'display'.
//** Error (suppressible): 48.sv(37): (vlog-13266) No actual value has been specified for a formal argument 'm_name' that does not have a default value.
