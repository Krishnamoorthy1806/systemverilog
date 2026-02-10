//transition class for memory
`define DEPTH 16
`define ADDR_WIDTH $clog2(`DEPTH)
`define WIDTH 08
class tx_mem;
	rand bit clk,rst,wr_rd;
	rand bit[`ADDR_WIDTH-1:0]addr;
	rand bit[`WIDTH-1:0]wdata;
		bit[`WIDTH-1:0]rdata;
	
	function void print();
		$display("clk=%b",clk);
		$display("rst=%b",rst);
		$display("wr_rd=%b",wr_rd);
		$display("addr=%0d",addr);
		$display("wdata=%0d",wdata);
		$display("rdata=%0d",rdata);
	endfunction

endclass

module top();
	tx_mem t1[7];
	initial begin
		for(int i=0;i<7;i++)begin
			t1[i]=new();
			t1[i].randomize();
			t1[i].print();
		end
	end
endmodule
/*
# clk=1
# rst=1
# wr_rd=0
# addr=14
# wdata=233
# rdata=0
# ---------------------------------------------
# clk=1
# rst=0
# wr_rd=0
# addr=12
# wdata=228
# rdata=0
# ---------------------------------------------
# clk=0
# rst=0
# wr_rd=1
# addr=13
# wdata=119
# rdata=0
# ---------------------------------------------
# clk=1
# rst=1
# wr_rd=0
# addr=2
# wdata=90
# rdata=0
# ---------------------------------------------
# clk=1
# rst=0
# wr_rd=0
# addr=14
# wdata=192
# rdata=0
# ---------------------------------------------
# clk=1
# rst=1
# wr_rd=0
# addr=0
# wdata=93
# rdata=0
# ---------------------------------------------
# clk=1
# rst=1
# wr_rd=0
# addr=9
# wdata=28
# rdata=0
*/
