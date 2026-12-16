class apb_random_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_random_sequence)

    function new(string name = "apb_random_sequence");
        super.new(name);
    endfunction

    virtual task body();

        apb_transaction tr;

        assert(randomize());

        repeat(num_transactions) begin

            tr = apb_transaction::type_id::create("tr");

            start_item(tr);

            assert(tr.randomize() with {

                // Legal aligned addresses
                paddr inside {[32'h0 : 32'hFF]};
                paddr[1:0] == 2'b00;

                // Random read/write
                pwrite dist {0 := 50, 1 := 50};

                // Valid strobes
                pstrb inside {[1:15]};

            });
          `uvm_info("RAND_SEQ",
          $sformatf("Generated: WRITE=%0d ADDR=0x%0h",
                    tr.pwrite, tr.paddr),
          UVM_LOW)

            finish_item(tr);

        end

    endtask

endclass