class apb_base_sequence extends uvm_sequence #(apb_transaction);

    `uvm_object_utils(apb_base_sequence)

    rand int unsigned num_transactions;

    constraint num_transactions_c {
      num_transactions inside {[90:100]};
    }

    function new(string name="apb_base_sequence");
        super.new(name);
    endfunction

    virtual task pre_body();

        if(!randomize())
            `uvm_fatal("RAND","Failed to randomize sequence");

        `uvm_info("BASE_SEQ",
                  $sformatf("num_transactions=%0d", num_transactions),
                  UVM_LOW);

    endtask

endclass