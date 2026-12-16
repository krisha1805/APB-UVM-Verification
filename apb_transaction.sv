class apb_transaction extends uvm_sequence_item;
	`uvm_object_utils(apb_transaction)
	
	rand bit [31:0] paddr;
	rand bit pwrite;
	rand bit [31:0] pwdata;
	rand bit [3:0] pstrb;
    rand bit [2:0] pprot;
	bit [31:0] prdata;
    bit pslverr;
	int unsigned wait_cycles;
	
	function new(string name = "apb_transaction");
		super.new(name);
	endfunction
function string convert2string();

    string op;

    op = pwrite ? "WRITE" : "READ ";

    return $sformatf(
        "%-6s | ADDR=%08h | WDATA=%08h | RDATA=%08h | STRB=%4b | WAIT=%0d | ERR=%0b",
        op,
        paddr,
        pwdata,
        prdata,
        pstrb,
        wait_cycles,
        pslverr
    );

endfunction

endclass