//transaction class for onchip protocol (APB protocol)
`define DEPTH 16
`define ADDR_WIDTH $clog2(`DEPTH)
`define WIDTH 08
`define SEL 4
class apb_tx;
	rand logic pclk,prst;
	rand logic [`ADDR_WIDTH-1:0]paddr;
	rand logic pwrite;
	rand logic[`WIDTH-1:0]pwdata;
		logic[`WIDTH-1:0]prdata;
	rand logic[`SEL-1:0]psel;
		logic perr;
	
	function void print();
		$display("pclk=%b",pclk);
		$display("prst=%b",prst);
		$display("pwrite=%b",pwrite);
		$display("paddr=%0d",paddr);
		$display("pwdata=%0d",pwdata);
		$display("prdata=%0d",prdata);
		$display("psel=%b",psel);
		$display("perr=%b",perr);
	endfunction
	
	constraint sel_c{
			//psel inside{4'b0000,4'b0001,4'b0010,4'b0100,4'b1000};
			$onehot0(psel);
	}
endclass

module top();
	apb_tx tx;
	initial begin
		tx=new();
		tx.randomize();
		tx.print();
	end
endmodule
w/# pclk=0
//# prst=0
//# pwrite=0
//# paddr=6
//# pwdata=41
//# prdata=0
//# psel=0100
//# perr=0
