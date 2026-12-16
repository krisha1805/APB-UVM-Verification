class apb_error_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_error_sequence)

    function new(string name = "apb_error_sequence");
        super.new(name);
    endfunction

    virtual task body();

        apb_transaction tr;

        assert(randomize());

      repeat(num_transactions) begin

            tr = apb_transaction::type_id::create("tr");

            start_item(tr);
assert(tr.randomize() with {

    paddr inside {[32'h100 : 32'h1FF]};
    paddr[1:0] == 2'b00;
    pwrite dist {0 := 50, 1 := 50};
    pstrb inside {[1:15]};

});



finish_item(tr);

        end

    endtask

endclass