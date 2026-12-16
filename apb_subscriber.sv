class apb_subscriber extends uvm_subscriber #(apb_transaction);
  `uvm_component_utils(apb_subscriber)

function new(string name, uvm_component parent);

    super.new(name, parent);

    apb_cg = new();

endfunction
	
covergroup apb_cg with function sample(apb_transaction tr);

    cp_addr : coverpoint tr.paddr[7:0]
    {
        bins low  = {[8'h00:8'h3F]};
        bins mid1 = {[8'h40:8'h7F]};
        bins mid2 = {[8'h80:8'hBF]};
        bins high = {[8'hC0:8'hFF]};
    }

    cp_rw : coverpoint tr.pwrite
    {
        bins read  = {1'b0};
        bins write = {1'b1};
    }

    cp_pstrb : coverpoint tr.pstrb iff (tr.pwrite)
    {
        bins single_byte = {
            4'b0001,
            4'b0010,
            4'b0100,
            4'b1000
        };

        bins multi_byte = {
            [4'b0011:4'b1111]
        };

        illegal_bins zero = {4'b0000};
    }

    cp_wait : coverpoint tr.wait_cycles
    {
        bins wait0 = {0};
        bins wait1 = {1};
        bins wait2 = {2};
        bins wait3 = {3};

        illegal_bins invalid = default;
    }

endgroup


virtual function void write(apb_transaction t);

    apb_cg.sample(t);

endfunction


  
  
virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);

    `uvm_info("COV",
        $sformatf("Coverage = %0.2f%%", apb_cg.get_coverage()),
        UVM_NONE)
endfunction



endclass