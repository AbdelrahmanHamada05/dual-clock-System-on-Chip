# Dual-Clock System-on-Chip — Clock Domain Crossing

## About

A Verilog mini-SoC demonstrating communication between two independent clock domains. A controller operating on `clk_ctrl` issues a command and start event; a worker operating on `clk_wrk` processes the command and returns a completion event. The top-level integrates pulse synchronization, two-flop synchronization, and edge detection to demonstrate common clock-domain-crossing (CDC) building blocks.

## Design blocks

- `ctrl_ip` — controller state machine that issues command data and waits for completion.
- `worker_ip` — worker state machine/counter that processes the command and generates a done pulse.
- `pulse_sync` — transfers pulse events between clock domains.
- `double_ff_sync` — synchronizes a single-bit control signal.
- `edge_detector` — converts the synchronized control level into an event.
- `mini_soc` — connects the controller and worker across the two clocks.

## Repository structure

- `RTL_Codes/` — controller, worker, top-level integration, and CDC modules.
- `Testbench/TB.v` — simulation testbench.

## CDC integration note

The current top-level connects the 8-bit command-data bus directly between clock domains. The single-bit control/event synchronizers do not by themselves guarantee safe transfer of a multi-bit bus. Treat this as a CDC learning exercise, and add a handshake or asynchronous FIFO before relying on the design for robust multi-bit data transfer.
