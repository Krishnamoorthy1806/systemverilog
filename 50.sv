//ethernet packet methods
class eth_pkt;
	//property declaration
	rand bit[55:0]preamble;
	rand bit[7:0]sof;
	rand bit[47:0] sa;
	rand bit[47:0]da;
	rand bit[15:0]len;
	rand byte data[$];
	rand bit[31:0]crc;
	static int count;

	//method declaration
	extern function void print(string str);
//	extern function void copy(output eth_pkt pkt);
//	extern function bit compare(eth_pkt pkt);
//	extern function void pack(output byte byteQ[$]);
	//extern function void unpack(byte[$]);
endclass

//print method definition
function void eth_pkt::print(string str);
	$display("-----------str=%s--------------",str);
	$display("preamble=%h",preamble);
	$display("sof=%h",sof);
	$display("sa=%h",sa);
	$display("da=%h",da);
	$display("len=%h",len);
	$display("crc=%h",crc);
	foreach(this.data[i])begin
		$display("data[%0d]=%h",i,data[i]);
	end
endfunction

//copy method definition
function void eth_pkt::copy(output eth_pkt pkt);
	pkt=new();
	pkt.preamble=this.preamble;
	pkt.sof=this.sof;
	pkt.sa=this.sof;
	pkt.da=this.sof;
	pkt.len=this.sof;
	pkt.crc=this.sof;
	pkt.data=this.sof;
endfunction

module top;
	eth_pkt pkt1;
	initial begin
		pkt1=new();
		pkt1.randomize();
		pkt1.print("pkt1");
	end
endmodule
//# -----------str=pkt1--------------
//# preamble=34f55c67f55619
//# sof=fb
//# sa=bfc19bdebc23
//# da=b36ab3c16d1d
//# len=ef8b
//# crc=1ed11013
