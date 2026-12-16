class apb_write_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_write_sequence)

    
    function new(string name = "apb_write_sequence");
        super.new(name);
    endfunction

    virtual task body();


        apb_transaction wr_tr;

        bit [31:0] addr;
        bit [31:0] data;


      

        repeat(num_transactions) begin

            //-----------------------------------------
            // Generate one address and one data value
            //-----------------------------------------
            assert(std::randomize(addr, data) with {

  				  addr inside {[32'h0 : 32'hFF]};
  				  addr[1:0] == 2'b00;

			});
          apb_address_db::get().add(addr);

            //-----------------------------------------
            // WRITE
            //-----------------------------------------
            wr_tr = apb_transaction::type_id::create("wr_tr");

            start_item(wr_tr);

            wr_tr.pwrite = 1;
            wr_tr.paddr  = addr;
            wr_tr.pwdata = data;
           wr_tr.pstrb = 4'b1111;
            finish_item(wr_tr);
			end

    endtask

endclass