//Type 3 Initializing using arguments values
class eth_pkt;
	rand bit[55:0]preamble;
	rand bit[7:0]sof;
	rand bit[47:0]sa;
		 bit[47:0]da;
	rand bit[15:0]len;
	rand byte payload[$];
		 bit[31:0]crc;
	function new(bit[55:0]preamble_t,bit[7:0]sof_t,bit[47:0]sa_t,bit[47:0]da_t,bit[15:0]len_t,bit[31:0]crc_t);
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
		eth_pkt p1=new(10,20,30,40,50,60);
		p1.print();
	end
endmodule
//# preamble=10
//# sof=20
//# sa=30
//# da=40
//# len=50
//# payload='{}
//# crc=60
