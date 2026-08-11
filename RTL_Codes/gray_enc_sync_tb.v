`timescale 1ns/1ps

module gray_enc_sync_tb;

    parameter WIDTH = 8;
    reg tx_clk;
    reg rx_clk;
    reg rst;
    reg [WIDTH-1:0] tx_data;
    wire [WIDTH-1:0] rx_data;

    gray_enc_sync #(.WIDTH(WIDTH), .RSTTYPE("ASYNC")) dut (
        .tx_clk(tx_clk),
        .rx_clk(rx_clk),
        .rst(rst),
        .tx_data(tx_data),
        .rx_data(rx_data)
    );

    initial begin
        tx_clk = 0;
        forever #5 tx_clk = ~tx_clk;
    end

    initial begin
        rx_clk = 0;
        forever #20 rx_clk = ~rx_clk;
    end

    initial begin
        rst = 1;
        tx_data = 0;
        #50;
        rst = 0;
        
        #20;
        tx_data = 8'h01;
        #100;
        tx_data = 8'h02;
        #100;
        tx_data = 8'h03;
        #100;
        tx_data = 8'hFF;
        #100;
        tx_data = 8'h00;
        
        #500;
        $stop;
    end

endmodule