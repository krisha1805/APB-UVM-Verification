class apb_base_test extends uvm_test;

    `uvm_component_utils(apb_base_test)

    apb_env        env;
    apb_vip_config cfg;

    function new(string name = "apb_base_test",
                 uvm_component parent = null);
        super.new(name,parent);
    endfunction


    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        cfg = apb_vip_config::type_id::create("cfg");

        if(!uvm_config_db#(virtual apb_if)::get(
                this,
                "",
                "vif",
                cfg.vif))
        begin
            `uvm_fatal("VIF","Unable to get virtual interface")
        end

        cfg.is_active = UVM_ACTIVE;

        uvm_config_db#(apb_vip_config)::set(
            this,
            "env",
            "cfg",
            cfg);

        env = apb_env::type_id::create("env", this);

    endfunction


virtual task start_sequence();
endtask

task run_phase(uvm_phase phase);


    phase.raise_objection(this);


    start_sequence();



    repeat(5) @(posedge cfg.vif.PCLK);

    phase.drop_objection(this);

endtask
endclass