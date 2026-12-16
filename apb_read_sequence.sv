class apb_read_sequence extends apb_base_sequence;

 `uvm_object_utils(apb_read_sequence)

    
    function new(string name = "apb_read_sequence");
        super.new(name);
    endfunction

    virtual task body();

        apb_transaction rd_tr;
 

        bit [31:0] addr;
        bit [31:0] data;



        repeat(num_transactions) begin

            //-----------------------------------------
            // Generate one address and one data value
            //-----------------------------------------
            
			if (!apb_address_db::get().get_random(addr))
		    `uvm_fatal("READ_SEQ", "No addresses available");

			
			//-----------------------------------------
            // READ SAME ADDRESS
            //-----------------------------------------
            rd_tr = apb_transaction::type_id::create("rd_tr");

            start_item(rd_tr);

            rd_tr.pwrite = 0;
            rd_tr.paddr  = addr;

            finish_item(rd_tr);

        end

    endtask

endclass