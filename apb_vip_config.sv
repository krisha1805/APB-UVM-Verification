class apb_vip_config extends uvm_object;
	virtual apb_if vif;
	`uvm_object_utils(apb_vip_config)
	
	uvm_active_passive_enum is_active ;
	bit enable_assertions;
	bit enable_coverage;
	bit supports_wait_states;
	bit supports_pprot;
	
	function new(string name = "apb_vip_config");
		super.new(name);
		is_active = UVM_ACTIVE;
		enable_assertions = 1;
		enable_coverage = 1;
		supports_wait_states = 1;
		supports_pprot = 1;
	endfunction

endclass