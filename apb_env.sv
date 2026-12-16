class apb_env extends uvm_env;

    `uvm_component_utils(apb_env)

    apb_master_agent master_agent;
    apb_slave_agent  slave_agent;

    apb_monitor      monitor;
	apb_scoreboard scoreboard;
    apb_subscriber   subscriber;

    apb_vip_config   cfg;

    function new(string name = "apb_env",
                 uvm_component parent = null);
        super.new(name,parent);
    endfunction


    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db#(apb_vip_config)::get(this,"","cfg",cfg))
            `uvm_fatal("CFG","Cannot get configuration")

        // Pass configuration to agents
        uvm_config_db#(apb_vip_config)::set(
            this,
            "master_agent",
            "cfg",
            cfg
        );

        uvm_config_db#(apb_vip_config)::set(
            this,
            "slave_agent",
            "cfg",
            cfg
        );

        // Pass interface to monitor
        uvm_config_db#(virtual apb_if)::set(
            this,
            "monitor",
            "vif",
            cfg.vif
        );

      master_agent = apb_master_agent::type_id::create("master_agent", this);
      slave_agent = apb_slave_agent::type_id::create("slave_agent", this);
      monitor = apb_monitor::type_id::create("monitor", this);
      subscriber = apb_subscriber::type_id::create("subscriber",this);
      scoreboard = apb_scoreboard::type_id::create("scoreboard", this);
		
    endfunction

function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    monitor.analysis_port.connect(subscriber.analysis_export);
    monitor.analysis_port.connect(scoreboard.analysis_imp);

endfunction

endclass