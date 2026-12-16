class apb_master_driver extends uvm_driver #(apb_transaction);

    `uvm_component_utils(apb_master_driver)
	apb_transaction req;
    virtual apb_if vif;

    function new(string name = "apb_master_driver",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if(!uvm_config_db #(virtual apb_if)::get(this, "", "vif", vif))
            `uvm_fatal(get_type_name(),
                       $sformatf("Failed to get virtual interface"))

    endfunction


    task run_phase(uvm_phase phase);

        // Drive bus to IDLE before starting
        drive_idle();
@(posedge vif.PRESETn);
        forever begin

            seq_item_port.get_next_item(req);

            drive_setup(req);

            drive_access();

            wait_for_ready();

            capture_response(req);

            drive_idle();

            seq_item_port.item_done();
          
        end

    endtask



    //--------------------------------------------------------
    // Drive SETUP phase
    //--------------------------------------------------------
    task drive_setup(apb_transaction tr);


        vif.PADDR   <= tr.paddr;
        vif.PWRITE  <= tr.pwrite;
        vif.PWDATA  <= tr.pwdata;
        vif.PPROT   <= tr.pprot;
        vif.PSTRB   <= tr.pstrb;

        vif.PSEL    <= 1'b1;
        vif.PENABLE <= 1'b0;

        @(posedge vif.PCLK);

    endtask



    //--------------------------------------------------------
    // Drive ACCESS phase
    //--------------------------------------------------------
    task drive_access();

		vif.PENABLE <= 1'b1;

		@(posedge vif.PCLK);

	endtask



    //--------------------------------------------------------
    // Wait until slave completes transfer
    //--------------------------------------------------------
task wait_for_ready();

    while (!vif.PREADY)
        @(posedge vif.PCLK);

    // Stay on the completion cycle
    @(posedge vif.PCLK);

endtask



    //--------------------------------------------------------
    // Capture slave response
    //--------------------------------------------------------
    task capture_response(apb_transaction tr);

        tr.pslverr = vif.PSLVERR;

        if(!tr.pwrite)
            tr.prdata = vif.PRDATA;

    endtask



    //--------------------------------------------------------
    // Return APB bus to IDLE
    //--------------------------------------------------------
    task drive_idle();
	vif.PSEL    <= 0;
    vif.PENABLE <= 0;
    vif.PWRITE  <= 0;
    vif.PADDR   <= 0;
    vif.PWDATA  <= 0;
    vif.PSTRB   <= 0;
    vif.PPROT   <= '0;

	endtask


endclass