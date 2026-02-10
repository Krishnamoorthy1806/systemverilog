//Type 2 field initialization
class eth_pkt;
	rand bit[55:0]preamble;
	rand bit[7:0]sof;
	rand bit[47:0]sa;
		 bit[47:0]da;
	rand bit[15:0]len;
	rand byte payload[$];
		 bit[31:0]crc;
	function new();
		preamble=100;
		sof=10;
		sa=20;
		da=30;
		len=15;
		foreach(payload[i]) payload[i]=0;
		crc=0;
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
		p1.print();
	end
endmodule
//# preamble=100
//# sof=10
//# sa=20
//# da=30
//# len=15
//# payload='{}
//# crc=0

