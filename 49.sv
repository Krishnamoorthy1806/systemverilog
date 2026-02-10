//Accessed to enumaration named constants declared inside the class from the class hierarchy
class bike;
	typedef enum{HERO,YAMAHA,ROYAL_ENFIELD,HONDA} brand;
	function void display(brand br);
		$display("Brand-->%0s",br.name);
	endfunction
endclass

module top;
	bike b1;
	initial begin
		b1=new();
		b1.display(bike::YAMAHA);
	end
endmodule

//# Brand-->YAMAHA

//Access to public ,protected base class members from within the subclass
class bike;
	typedef enum{HERO,YAMAHA,ROYAL_ENFIELD,HONDA} brand;
endclass

class ex_bike extends bike;
	function void display();
		$display("Brand-->%0s",bike::ROYAL_ENFIELD);

	endfunction
endclass

module top;
	ex_bikes e1;
	initial begin
		e1=new();
		e1.display();
	end
endmodule

//# Brand-->ROYAL_ENFIELD
