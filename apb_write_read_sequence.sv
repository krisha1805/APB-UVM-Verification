class apb_write_read_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_write_read_sequence)


    
    function new(string name = "apb_write_read_sequence");
        super.new(name);
    endfunction

    virtual task body();

        apb_transaction wr_tr;
        apb_transaction rd_tr;

        bit [31:0] addr;
        bit [31:0] data;

       assert(randomize());

        repeat(num_transactions) begin

            //-----------------------------------------
            // Generate one address and one data value
            //-----------------------------------------
            assert(std::randomize(addr, data) with {

                addr inside {[32'h0 : 32'hFF]};
                addr[1:0] == 2'b00;

            });

            //-----------------------------------------
            // WRITE
            //-----------------------------------------
            wr_tr = apb_transaction::type_id::create("wr_tr");

            start_item(wr_tr);

            wr_tr.pwrite = 1;
            wr_tr.paddr  = addr;
            wr_tr.pwdata = data;
           wr_tr.pstrb = $urandom_range(1,15);
            finish_item(wr_tr);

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