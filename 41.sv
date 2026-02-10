//Type 3 initializing with default arguments
class eth_pkt;
	rand bit[55:0]preamble;
	rand bit[7:0]sof;
	rand bit[47:0]sa;
		 bit[47:0]da;
	rand bit[15:0]len;
	rand byte payload[$];
		 bit[31:0]crc;
	function new(bit[55:0]preamble_t=100,bit[7:0]sof_t=200,bit[47:0]sa_t=300,bit[47:0]da_t=400,bit[15:0]len_t=50,bit[31:0]crc_t=0);
	preamble=preamble_t;
	sof=sof_t;
	sa=sa_t;
	da=da_t;
	len=len_t;
	crc=crc_t;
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
//# sof=200
//# sa=300
//# da=400
//# len=50
//# payload='{}
//# crc=0
