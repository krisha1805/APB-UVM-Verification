class apb_regression_test extends apb_base_test;

    `uvm_component_utils(apb_regression_test)

    function new(string name="apb_regression_test",
                 uvm_component parent=null);
        super.new(name,parent);
    endfunction

    virtual task start_sequence();

        apb_write_sequence      wr_seq;
        apb_read_sequence       rd_seq;
        apb_write_read_sequence wr_rd_seq;
        apb_random_sequence     rand_seq;
        apb_error_sequence      err_seq;

        wr_seq = apb_write_sequence::type_id::create("wr_seq");
        rd_seq = apb_read_sequence::type_id::create("rd_seq");
        wr_rd_seq = apb_write_read_sequence::type_id::create("wr_rd_seq");
        rand_seq = apb_random_sequence::type_id::create("rand_seq");
        err_seq = apb_error_sequence::type_id::create("err_seq");

      	
      	apb_address_db::get().clear();
      
        `uvm_info("REGRESSION","Running WRITE test",UVM_LOW)
        wr_seq.start(env.master_agent.m_seqr);

        `uvm_info("REGRESSION","Running READ test",UVM_LOW)
        rd_seq.start(env.master_agent.m_seqr);

        `uvm_info("REGRESSION","Running WRITE_READ test",UVM_LOW)
        wr_rd_seq.start(env.master_agent.m_seqr);

        `uvm_info("REGRESSION","Running RANDOM test",UVM_LOW)
        rand_seq.start(env.master_agent.m_seqr);

        `uvm_info("REGRESSION","Running ERROR test",UVM_LOW)
        err_seq.start(env.master_agent.m_seqr);

    endtask

endclass