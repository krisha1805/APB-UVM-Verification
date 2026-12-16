class apb_slave_agent extends uvm_agent;
	`uvm_component_utils(apb_slave_agent)
	
	apb_slave_driver s_drv;

	apb_vip_config cfg;
	apb_slave_model model;
	
	function new(string name = "apb_slave_agent", uvm_component parent);
		super.new(name,parent);
	endfunction
	
function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(apb_vip_config)::get(this, "", "cfg", cfg))
        `uvm_fatal("CONFIG", "Cannot get config")


    if (cfg.is_active == UVM_ACTIVE) begin
        uvm_config_db#(virtual apb_if)::set(
            this,
            "s_drv",
            "vif",
            cfg.vif
        );
		uvm_config_db#(apb_vip_config)::set(
			this,
			"s_drv",
			"cfg",
			cfg
		);
        s_drv = apb_slave_driver::type_id::create("s_drv", this);
        model = apb_slave_model::type_id::create("model");
        
    end

endfunction
function void connect_phase(uvm_phase phase);

    super.connect_phase(phase);

    if(cfg.is_active == UVM_ACTIVE)
        s_drv.model = model;

endfunction
endclass