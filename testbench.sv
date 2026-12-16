`timescale 1ns/1ps

module tb_top;

    import uvm_pkg::*;
    import apb_vip_pkg::*;

    //------------------------------------------------------------
    // Clock & Reset
    //------------------------------------------------------------

    bit PCLK;
    bit PRESETn;

    //------------------------------------------------------------
    // Clock Generation
    //------------------------------------------------------------

    initial begin
        PCLK = 0;
        forever #5 PCLK = ~PCLK;      // 100 MHz
    end

    //------------------------------------------------------------
    // Reset Generation
    //------------------------------------------------------------

    initial begin
        PRESETn = 0;
        repeat(5) @(posedge PCLK);
        PRESETn = 1;
    end

    //------------------------------------------------------------
    // Interface
    //------------------------------------------------------------

    apb_if apb_vif(
        .PCLK(PCLK),
        .PRESETn(PRESETn)
    );
apb_assertions apb_assert_inst(apb_vif);
    //------------------------------------------------------------
    // UVM Configuration
    //------------------------------------------------------------

    initial begin

        uvm_config_db#(virtual apb_if)::set(
            null,
            "*",
            "vif",
            apb_vif
        );

        run_test();

    end
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_top);
end

endmodule