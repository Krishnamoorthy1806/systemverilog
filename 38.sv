//4 different styles of coding function new
//Type 1 Default definition
class eth_pkt;
	rand bit[55:0]preamble;
	rand bit[7:0]sof;
	rand bit[47:0]sa;
		 bit[47:0]da;
	rand bit[15:0]len;
	rand byte payload[$];
		 bit[31:0]crc;
	function new();
		$display("New is the default function of system verilog class");
	endfunction
	function print();
		$display("\n-----------------------------------------------------");
		$display("preamble=%0d",preamble);
		$display("sof=%0d",sof);
		$display("sa=%0d",sa);
		$display("da=%0d",da);
		$display("len=%0d",len);
		$display("payload=%p",payload);
		$display("crc=%0d",crc);
	endfunction

	constraint constraint_name{
		len inside {[0:15]};
		payload.size()==len;
	}
endclass

module top;
	initial begin
		eth_pkt p1=new();
		p1.randomize();
		p1.print();
	end
endmodule

//# New is the default function of system verilog class
//# 
//# -----------------------------------------------------
//# preamble=21771080644070248
//# sof=80
//# sa=41612830463974
//# da=0
//# len=9
//# payload='{27, 109, -95, 94, 47, 27, 57, -118, 6}
//# crc=0
