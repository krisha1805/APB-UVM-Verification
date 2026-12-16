class apb_master_agent extends uvm_agent;
	`uvm_component_utils(apb_master_agent)
	
	apb_master_driver m_drv;

	apb_master_sequencer m_seqr;
	apb_vip_config cfg;
	
	function new(string name = "apb_master_agent", uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(apb_vip_config) :: get(this,"","cfg",cfg))
		begin
		`uvm_fatal("CONFIG","cannot get value from config db")
		end
		if(cfg.is_active == UVM_ACTIVE)
		begin
		uvm_config_db #(virtual apb_if)::set(
			this,
			"m_drv",
			"vif",
			cfg.vif
		);
		
		m_drv  = apb_master_driver::type_id::create("m_drv", this);
		m_seqr = apb_master_sequencer::type_id::create("m_seqr", this);
		end
	endfunction
	
	function void connect_phase (uvm_phase phase);
		super.connect_phase(phase);
		if(cfg.is_active == UVM_ACTIVE)
		begin
		m_drv.seq_item_port.connect(m_seqr.seq_item_export);
		end
	endfunction
	

endclass