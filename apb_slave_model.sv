class apb_slave_model extends uvm_object;
import apb_utils_pkg::*;
    `uvm_object_utils(apb_slave_model)

    // Simple 256 x 32-bit memory
    bit [31:0] mem [256];

    function new(string name = "apb_slave_model");
        super.new(name);
    endfunction

    //----------------------------------------------------------
    // Reset Memory (optional utility)
    //----------------------------------------------------------
    function void reset();
        foreach(mem[i])
            mem[i] = '0;
    endfunction

    //----------------------------------------------------------
    // Process APB Request
    //----------------------------------------------------------
    virtual task process_request(
        input  apb_transaction req,
        output apb_transaction rsp
    );

        rsp = apb_transaction::type_id::create("rsp");

        //------------------------------------------------------
        // Default response
        //------------------------------------------------------
        rsp.wait_cycles = 0;
        rsp.pslverr     = 0;
        rsp.prdata      = '0;

        //------------------------------------------------------
        // Address check
        //------------------------------------------------------
        if(req.paddr > 8'hFF) begin
            rsp.pslverr = 1;
            return;
        end

        //------------------------------------------------------
        // WRITE
        //------------------------------------------------------
        if(req.pwrite) begin

            mem[req.paddr] = apply_strobe(
                                mem[req.paddr],
                                req.pwdata,
                                req.pstrb
                             );

        end

        //------------------------------------------------------
        // READ
        //------------------------------------------------------
        else begin

            rsp.prdata = mem[req.paddr];

        end

        //------------------------------------------------------
        // Optional Random Wait States
        //------------------------------------------------------
        rsp.wait_cycles = $urandom_range(0,3);

    endtask

    //----------------------------------------------------------
    // Byte Strobe Helper
    //----------------------------------------------------------
//imported the pkg

endclass