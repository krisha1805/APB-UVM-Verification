
class apb_monitor extends uvm_monitor;
	virtual apb_if vif;
	`uvm_component_utils(apb_monitor)
	uvm_analysis_port #(apb_transaction) analysis_port;
	apb_transaction tr;
	int unsigned wait_cnt;
	
	function new(string name = "apb_monitor", uvm_component parent = null);
		super.new(name,parent);
		analysis_port = new("analysis_port", this);
		
		
	endfunction

	function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if (!uvm_config_db # (virtual apb_if)::get(this,"","vif",vif))
		begin
			`uvm_fatal("NO INTERFACE","virtual interface not found");
		end

	endfunction
	
task run_phase(uvm_phase phase);


    forever begin

        wait_for_setup();

        capture_request();

        wait_for_access();

        capture_response();

        publish_transaction();

    end

endtask

task wait_for_setup();

    while (!(vif.PSEL === 1'b1 &&
             vif.PENABLE === 1'b0))
    begin
        @(posedge vif.PCLK);

        if (!vif.PRESETn)
            continue;
    end

endtask
	
task capture_request();

    tr = apb_transaction::type_id::create($sformatf("tr_%0t", $time));

    tr.pwrite = vif.PWRITE;
    tr.paddr  = vif.PADDR;
    tr.pwdata = vif.PWDATA;
    tr.pstrb  = vif.PSTRB;
    tr.pprot  = vif.PPROT;

endtask

task wait_for_access();

    do begin
        @(posedge vif.PCLK);
    end while (!(vif.PSEL    === 1'b1 &&
                 vif.PENABLE === 1'b1));

   wait_cnt = 0;

while (1) begin

    @(posedge vif.PCLK);

    if (vif.PREADY)
        break;

    wait_cnt++;

end

 

endtask

task capture_response();

    tr.wait_cycles = wait_cnt;

    tr.pslverr = vif.PSLVERR;

    if(!tr.pwrite)
        tr.prdata = vif.PRDATA;

endtask	

task publish_transaction();

    `uvm_info("MON", tr.convert2string(), UVM_LOW)

    analysis_port.write(tr);

endtask

endclass