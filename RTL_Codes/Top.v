module mini_soc (
    input wire clk_ctrl,
    input wire clk_wrk,
    input wire rst_n
);
    wire start_pulse_ctrl;
    wire start_pulse_wrk;
    wire cmd_valid_ctrl;
    wire cmd_valid_wrk;
    wire cmd_ready;
    wire [7:0] cmd_data_ctrl;
    wire [7:0] cmd_data_wrk;
    wire done_pulse_wrk;
    wire done_pulse_ctrl;
    wire cmd_valid_sync_wrk;
    wire done_pulse_sync_ctrl;
    assign cmd_ready        = 1'b1;  // always ready

    // Direct assignments (NO synchronization)

    // Instantiate the four required modules (representing the four blue boxes) 
    // and reconnect the signals after resolving the CDC issues instead of Direct assignments above.
    ////////////////////////////////////////////////////////////////////////////////////////////////
        //Instantiate Here
        //First Problem
        pulse_sync dut1(.clk1(clk_ctrl), .clk2(clk_wrk), .rst_n(rst_n), .pin(start_pulse_ctrl), .pout(start_pulse_wrk));
        //Second Problem
        double_ff_sync dut2 (.clk(clk_wrk), .rst_n(rst_n), .d(cmd_valid_ctrl), .q(cmd_valid_sync_wrk));
        edge_detector dut3(.clk(clk_wrk), .rst_n(rst_n), .d(cmd_valid_sync_wrk), .q(cmd_valid_wrk));
        //Third Problem
        pulse_sync dut4(.clk1(clk_wrk), .clk2(clk_ctrl), .rst_n(rst_n), .pin(done_pulse_wrk), .pout(done_pulse_ctrl));
    ////////////////////////////////////////////////////////////////////////////////////////////////
        assign cmd_data_wrk = cmd_data_ctrl;

    // Instantiate CTRL IP
    ctrl_ip u_ctrl (
        .clk         (clk_ctrl),
        .rst_n       (rst_n),
        .start_pulse (start_pulse_ctrl),
        .cmd_valid   (cmd_valid_ctrl),
        .cmd_data    (cmd_data_ctrl),
        .cmd_ready   (cmd_ready),
        .done_pulse  (done_pulse_ctrl)
    );

    // Instantiate WORKER IP
    worker_ip u_worker (
        .clk         (clk_wrk),
        .rst_n       (rst_n),
        .start_pulse (start_pulse_wrk),
        .cmd_valid   (cmd_valid_wrk),            
        .cmd_data    (cmd_data_wrk),
        .done_pulse  (done_pulse_wrk)
    );
endmodule

