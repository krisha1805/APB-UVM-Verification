class apb_master_sequencer extends uvm_sequencer #(apb_transaction);
	`uvm_component_utils(apb_master_sequencer)
	
	function new(string name = "apb_master_sequencer",uvm_component parent = null);
		super.new(name,parent);
	endfunction
endclass