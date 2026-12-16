class apb_random_test extends apb_base_test;

    `uvm_component_utils(apb_random_test)

    function new(string name="apb_random_test", uvm_component parent=null);
        super.new(name,parent);
    endfunction

virtual task start_sequence();

    apb_random_sequence seq;

    seq = apb_random_sequence::type_id::create("seq");
    seq.start(env.master_agent.m_seqr);

endtask

endclass