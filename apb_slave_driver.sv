class apb_slave_driver extends uvm_driver #(apb_transaction);

    `uvm_component_utils(apb_slave_driver)

    apb_vip_config cfg;
    virtual apb_if vif;

	apb_slave_model model;

	apb_transaction req;
	apb_transaction rsp;
	
    function new(string name="apb_slave_driver",
                 uvm_component parent=null);
        super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if(!uvm_config_db #(virtual apb_if)::get(this,"","vif",vif))
            `uvm_fatal("VIF","Cannot get virtual interface")

        if(!uvm_config_db #(apb_vip_config)::get(this,"","cfg",cfg))
            `uvm_fatal("CFG","Cannot get configuration")
			

	req = apb_transaction::type_id::create("req");
	rsp = apb_transaction::type_id::create("rsp");
		

		
    endfunction

    task run_phase(uvm_phase phase);
	
	if(model == null)
			`uvm_fatal("MODEL", "Slave model is not connected")
			
		drive_idle();
        forever begin

            wait_for_setup();

            capture_request();
        

            wait_for_access();

            model.process_request(req, rsp);

            drive_response();

            finish_transaction();

        end

    endtask


    task wait_for_setup();
      while(!(vif.PSEL === 1'b1 &&
        vif.PENABLE === 1'b0))
		begin
		@(posedge vif.PCLK);
		if(!vif.PRESETn)
			continue;
		end
    endtask

task wait_for_access();

    while(!(vif.PSEL    === 1'b1 &&
            vif.PENABLE === 1'b1))
        @(posedge vif.PCLK);

endtask


    task capture_request();

        req.paddr  <= vif.PADDR;
        req.pwrite <= vif.PWRITE;
        req.pwdata <= vif.PWDATA;
        req.pprot  <= vif.PPROT;
        req.pstrb  <= vif.PSTRB;

    endtask


    task drive_response();

        repeat(rsp.wait_cycles)
            @(posedge vif.PCLK);

        vif.PSLVERR <= rsp.pslverr;
        vif.PREADY  <= 1'b1;

        if(!req.pwrite)
            vif.PRDATA <= rsp.prdata;

    endtask


    task finish_transaction();

		@(posedge vif.PCLK);

		drive_idle();

	endtask


    task drive_idle();

        vif.PREADY  <= 1'b0;
        vif.PSLVERR <= 1'b0;
        vif.PRDATA  <= '0;

    endtask
	

endclass