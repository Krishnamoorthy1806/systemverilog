//transaction class of offchip protocol ethernet-mac
class eth_pkt;
	rand bit[55:0]preamble;
	rand bit[7:0]sof;
	rand bit[47:0]sa;
	rand bit[15:0] len;
		 bit[31:0] crc;
	rand byte payload[$];

	function void print();
		$display("preamble=%0d",preamble);
		$display("sof=%0d",sof);
		$display("sa=%0d",sa);
		$display("len=%0d",len);
		$display("crc=%0d",crc);
		$display("payload=%p",payload);
	endfunction
	constraint len_c{
			len inside {[1:15]};
			payload.size()==len;
	}
endclass

module top();
	eth_pkt tx;
	initial begin
		tx=new();
		tx.randomize();
		tx.print();
	end
endmodule

//# preamble=14906476018882073
//# sof=251
//# sa=210838264658979
//# len=2
//# crc=0
//# payload='{-51, -99}
