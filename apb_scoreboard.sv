class apb_scoreboard extends uvm_scoreboard;
import apb_utils_pkg::*;
    `uvm_component_utils(apb_scoreboard)

    uvm_analysis_imp #(apb_transaction, apb_scoreboard) analysis_imp;

    // Reference Memory
    bit [31:0] ref_mem [256];

    function new(string name = "apb_scoreboard",
                 uvm_component parent = null);
        super.new(name, parent);
        analysis_imp = new("analysis_imp", this);
    endfunction


    // Initialize reference memory
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        foreach (ref_mem[i])
            ref_mem[i] = '0;
    endfunction


    // Called automatically by the monitor
 function void write(apb_transaction tr);
      /*  `uvm_info("SCOREBOARD",
                  $sformatf("Received Transaction : WRITE=%0d ADDR=0x%0h",
                            tr.pwrite, tr.paddr),
                  UVM_LOW)*/

        // WRITE Transaction
        if(tr.pwrite) begin

    ref_mem[tr.paddr] =
        apply_strobe(ref_mem[tr.paddr],
                     tr.pwdata,
                     tr.pstrb);

/*    `uvm_info("SCOREBOARD",
        $sformatf("WRITE : ADDR=0x%0h DATA=0x%08h PSTRB=%b",
                  tr.paddr,
                  ref_mem[tr.paddr],
                  tr.pstrb),
        UVM_LOW);
*/
end

        // READ Transaction
        else begin
/*`uvm_info(get_type_name(),
          $sformatf("Generated READ transaction ADDR=0x%0h", tr.paddr),
          UVM_LOW)*/
            if (ref_mem[tr.paddr] == tr.prdata) begin

            /*    `uvm_info("SCOREBOARD",
                          $sformatf("READ PASS : ADDR=0x%0h EXPECTED=0x%0h RECEIVED=0x%0h",
                                    tr.paddr,
                                    ref_mem[tr.paddr],
                                    tr.prdata),
                          UVM_LOW)
*/
            end
            else begin

                `uvm_error("SCOREBOARD",
                           $sformatf("READ FAIL : ADDR=0x%0h EXPECTED=0x%0h RECEIVED=0x%0h",
                                     
                                     tr.paddr,
                                     ref_mem[tr.paddr],
                                     tr.prdata))

            end

        end

    endfunction
//imported pkg for stb checking
endclass