class apb_write_test extends apb_base_test;

    `uvm_component_utils(apb_write_test)

    function new(string name="apb_write_test", uvm_component parent=null);
        super.new(name,parent);
    endfunction

virtual task start_sequence();

    apb_write_sequence seq;

    seq = apb_write_sequence::type_id::create("seq");
    seq.start(env.master_agent.m_seqr);

endtask

endclass