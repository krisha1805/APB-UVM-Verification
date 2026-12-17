# APB Protocol Verification IP using SystemVerilog and UVM

## Overview

## Overview

## Overview

This project implements a **UVM-based Verification IP (VIP) for the AMBA APB4 protocol** using SystemVerilog and UVM 1.2.

The verification environment includes APB master and slave agents for generating and verifying APB transactions. It uses directed and constrained-random stimulus, protocol monitoring, transaction-level checking, SystemVerilog Assertions (SVA), and functional coverage.

The environment verifies APB read and write operations, wait-state handling, back-to-back transactions, and error scenarios.
## APB Simulation Waveform

The waveform below shows APB bus activity during simulation, including
address, read/write control, data transfer, and wait-state behaviour.

![APB Protocol Waveform](results/apb_protocol_waveform.png)


## Key Features

- APB master and slave RTL design.
- Memory-mapped registers supporting read and write operations.
- Support for wait states (`PREADY`), byte strobes (`PSTRB`), and error responses (`PSLVERR`).
- Directed and constrained-random transaction generation.
- Read, write, write-read, random, and error test scenarios.
- SystemVerilog Assertions (SVA) for protocol checking.
- UVM scoreboard for transaction-level checking.
- Functional coverage using UVM covergroups.

## UVM Architecture

The verification environment consists of the following components:

- **Sequences and Sequencer:** Generate and control APB transactions.
- **Drivers:** Drive transactions onto the APB interface.
- **Monitor:** Observes and publishes completed transactions.
- **Scoreboard:** Compares actual and expected responses.
- **Subscriber:** Collects functional coverage.
- **Environment:** Integrates the master agent, slave agent, scoreboard, and subscriber.

## Simulation Results

The APB UVM regression was executed using **EDA Playground with Synopsys VCS and UVM 1.2**. Coverage analysis was performed using Synopsys URG.

| Metric | Result |
|---|---:|
| Functional Coverage | 100% |
| Line Coverage | 100% |
| Combined Assertion Coverage | 90% |
| Overall Coverage Score | 96.67% |
| UVM Errors | 0 |
| UVM Fatal Errors | 0 |

*Note: Branch and condition coverage were not reported in the generated coverage database. The APB verification hierarchy achieved 100% assertion coverage.*

## Tools and Technologies

- SystemVerilog
- UVM 1.2
- Synopsys VCS
- Synopsys URG
- SystemVerilog Assertions (SVA)
- EDA Playground

## Repository Structure

```text
APB-UVM-Verification/
│
├── design.sv
├── testbench.sv
├── apb_assertions.sv
├── run.bash
│
├── apb_transaction.sv
├── apb_vip_config.sv
├── apb_address_db.sv
│
├── apb_master_agent.sv
├── apb_master_driver.sv
├── apb_master_sequencer.sv
│
├── apb_slave_agent.sv
├── apb_slave_driver.sv
├── apb_slave_model.sv
│
├── apb_monitor.sv
├── apb_subscriber.sv
├── apb_scoreboard.sv
├── apb_env.sv
│
├── apb_base_sequence.sv
├── apb_write_sequence.sv
├── apb_read_sequence.sv
├── apb_write_read_sequence.sv
├── apb_random_sequence.sv
├── apb_error_sequence.sv
│
├── apb_base_test.sv
├── apb_write_test.sv
├── apb_read_test.sv
├── apb_write_read_test.sv
├── apb_random_test.sv
├── apb_error_test.sv
├── apb_regression_test.sv
│
└── results/
    ├── apb_protocol_waveform.png
    ├── functional_coverage.png
    ├── total_coverage_summary.png
    └── uvm_report_summary.png
## Simulation and Execution

The project was developed and simulated using EDA Playground with Synopsys VCS and UVM 1.2.

The provided `run.bash` script documents the compilation, simulation, and coverage-report generation flow for users with a locally configured Synopsys VCS and URG environment.

To execute locally:

```bash
chmod +x run.bash
./run.bash
```

The script compiles the design, runs the APB UVM regression, collects coverage, and generates a coverage report in the `urgReport/` directory.

## Repository Contents

- `design.sv` – APB RTL, interface, and UVM package.
- `testbench.sv` – Top-level testbench.
- `apb_assertions.sv` – APB protocol assertions.
- Supporting SystemVerilog files – UVM components, sequences, tests, and coverage.
- `run.bash` – Compilation, simulation, and coverage script.
- `results/` – Simulation and coverage screenshots.
