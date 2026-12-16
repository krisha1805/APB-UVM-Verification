interface apb_if(
    input logic PCLK,
    input logic PRESETn
);
    // APB Bus signals
    logic        PSEL;
    logic        PENABLE;
    logic        PWRITE;
    logic [31:0] PWDATA;
    logic [31:0] PADDR;
    logic [2:0]  PPROT;
    logic [3:0]  PSTRB;
    logic [31:0] PRDATA;
    logic        PREADY;
    logic        PSLVERR;
  


endinterface
package apb_utils_pkg;

function automatic bit [31:0] apply_strobe
(
    input bit [31:0] old_data,
    input bit [31:0] new_data,
    input bit [3:0]  pstrb
);

    bit [31:0] result;

    result = old_data;

    for (int i = 0; i < 4; i++) begin
        if (pstrb[i])
            result[i*8 +: 8] = new_data[i*8 +: 8];
    end

    return result;

endfunction

endpackage
package apb_vip_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
  import apb_utils_pkg::*;
    // Transaction & Configuration
    `include "apb_transaction.sv"
    `include "apb_vip_config.sv"
	`include "apb_address_db.sv"

    // Master
    `include "apb_master_driver.sv"
    `include "apb_master_sequencer.sv"
    `include "apb_master_agent.sv"


    // Slave
`include "apb_slave_model.sv"
`include "apb_slave_driver.sv"
`include "apb_slave_agent.sv"


    // Monitor & Coverage
    `include "apb_monitor.sv"
    `include "apb_subscriber.sv"
	`include "apb_scoreboard.sv"
// Sequences
`include "apb_base_sequence.sv"
`include "apb_write_sequence.sv"
`include "apb_read_sequence.sv"
`include "apb_write_read_sequence.sv"
`include "apb_random_sequence.sv"
`include "apb_error_sequence.sv" // optional but recommended


    // Environment
    `include "apb_env.sv"
// Tests
`include "apb_base_test.sv"
`include "apb_write_test.sv"
`include "apb_read_test.sv"
`include "apb_write_read_test.sv"
`include "apb_random_test.sv"
`include "apb_error_test.sv"
`include "apb_regression_test.sv"

endpackage