//user defined methods in class
class eth_pkt;
	rand bit[55:0]preamble;
	rand bit[7:0]sof;
	rand bit[47:0]sa;
	rand bit[47:0]da;
	rand bit[15:0]len;
	rand byte payload[$];
		 bit[31:0]crc;
	//print method
	function void print(input string str="eth_pkt");
		$display("\n-----------------------print_method=%s----------------------------------",str);
		$display("preamble=%0d",preamble);
		$display("sof=%0d",sof);
		$display("sa=%0d",sa);
		$display("da=%0d",da);
		$display("len=%0d",len);
		$display("payload=%p",payload);
		$display("crc=%0d",crc);
	endfunction

	//copy method
	function void copy(input eth_pkt ep1,output eth_pkt ep2);
		ep2=new();
		ep2.preamble= ep1.preamble;
		ep2.sof     = ep1.sof;
		ep2.sa      = ep1.sa;
		ep2.da      = ep1.da;
		ep2.len     = ep1.len;
		ep2.payload = ep1.payload;
		ep2.crc     = ep1.crc;
	endfunction

	//compare method
	function bit compare(input eth_pkt ep1,ep2);
		if(
		ep2.preamble== ep1.preamble &&  
		ep2.sof     == ep1.sof      &&
		ep2.sa      == ep1.sa		 &&
		ep2.da      == ep1.da		 &&
		ep2.len     == ep1.len       &&
		ep2.payload == ep1.payload  &&
		ep2.crc     == ep1.crc
		) return 1;
		else return 0;
	endfunction

	//pack method
	function void pack(input eth_pkt ep1,output byte byteQ[$]);
		byteQ={<<byte{ep1.preamble,ep1.sof,ep1.sa,ep1.da,ep1.len,ep1.payload,ep1.crc}};
	endfunction

	//pack method
	function void unpack(input byte byteQ[$],output eth_pkt ep1);
		ep1=new();
		{<<byte{ep1.preamble,ep1.sof,ep1.sa,ep1.da,ep1.len,ep1.payload,ep1.crc}}=byteQ;
	endfunction

	constraint constraint_name{
		len inside {[0:15]};
		payload.size()==len;
	}
endclass

module top();
	eth_pkt pkt1,pkt2,pkt3;
	byte byteQ[$];
	initial begin
		pkt1=new();
		pkt1.randomize();
		pkt1.print("pkt1");
		$display("-------------------------------------------------------");
		pkt1.copy(pkt1,pkt2);
		pkt2.print("pkt2");
		$display("-------------------------------------------------------");
		if(pkt1.compare(pkt1,pkt2)) $display("Pkt1 and pkt2 both are same");
		else $display("pkt1 and pkt2 are not same");
		$display("-------------------------------------------------------");
		pkt1.pack(pkt1,byteQ);
		$display("byteQ=%p",byteQ);
		$display("-------------------------------------------------------");
		pkt3.unpack(byteQ,pkt3);
		pkt3.print("pkt3");
		$display("-------------------------------------------------------");
		if(pkt1.compare(pkt1,pkt3)) $display("Pkt1 and pkt3 both are same");
		else $display("pkt1 and pkt3 are not same");

	end
endmodule

//# -----------------------print_method=pkt1----------------------------------
//# preamble=14906476018882073
//# sof=251
//# sa=210838264658979
//# da=197270863703325
//# len=9
//# payload='{-51, -99, -18, -71, -68, -58, 20, 120, 111}
//# crc=0
//# -------------------------------------------------------
//# 
//# -----------------------print_method=pkt2----------------------------------
//# preamble=14906476018882073
//# sof=251
//# sa=210838264658979
//# da=197270863703325
//# len=9
//# payload='{-51, -99, -18, -71, -68, -58, 20, 120, 111}
//# crc=0
//# -------------------------------------------------------
//# Pkt1 and pkt2 both are same
//# -------------------------------------------------------
//# byteQ='{0, 0, 0, 0, 111, 120, 20, -58, -68, -71, -18, -99, -51, 9, 0, 29, 109, -63, -77, 106, -77, 35, -68, -34, -101, -63, -65, -5, 25, 86, -11, 103, 92, -11, 52}
//# -------------------------------------------------------
//# 
//# -----------------------print_method=pkt3----------------------------------
//# preamble=14906476018882073
//# sof=251
//# sa=210838264658979
//# da=197270863703325
//# len=9
//# payload='{-51, -99, -18, -71, -68, -58, 20, 120, 111}
//# crc=0
//# -------------------------------------------------------
//# Pkt1 and pkt3 both are same# -----------------------print_method=pkt1----------------------------------
//# preamble=14906476018882073
//# sof=251
//# sa=210838264658979
//# da=197270863703325
//# len=9
//# payload='{-51, -99, -18, -71, -68, -58, 20, 120, 111}
//# crc=0
//# -------------------------------------------------------
//# 
//# -----------------------print_method=pkt2----------------------------------
//# preamble=14906476018882073
//# sof=251
//# sa=210838264658979
//# da=197270863703325
//# len=9
//# payload='{-51, -99, -18, -71, -68, -58, 20, 120, 111}
//# crc=0
//# -------------------------------------------------------
//# Pkt1 and pkt2 both are same
//# -------------------------------------------------------
//# byteQ='{0, 0, 0, 0, 111, 120, 20, -58, -68, -71, -18, -99, -51, 9, 0, 29, 109, -63, -77, 106, -77, 35, -68, -34, -101, -63, -65, -5, 25, 86, -11, 103, 92, -11, 52}
//# -------------------------------------------------------
//# 
//# -----------------------print_method=pkt3----------------------------------
//# preamble=14906476018882073
//# sof=251
//# sa=210838264658979
//# da=197270863703325
//# len=9
//# payload='{-51, -99, -18, -71, -68, -58, 20, 120, 111}
//# crc=0
//# -------------------------------------------------------
//# Pkt1 and pkt3 both are same
