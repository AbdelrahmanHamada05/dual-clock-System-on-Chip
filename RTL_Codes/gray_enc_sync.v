module gray_enc_sync #(
    parameter WIDTH = 8,
    parameter RSTTYPE = "SYNC"
)(
    input tx_clk, rx_clk, rst,
    input [WIDTH-1:0] tx_data,
    output [WIDTH-1:0] rx_data
);

    wire [WIDTH-1:0] gray_fst_conv;
    reg  [WIDTH-1:0] gray_tx;
    wire [WIDTH-1:0] gray_rx;

bin2gray #(.WIDTH(WIDTH)) first_conv (.bin(tx_data), .gray(gray_fst_conv));

generate
    if(RSTTYPE == "ASYNC") begin
        always @(posedge tx_clk or posedge rst) begin
            if(rst) begin
                gray_tx <= {WIDTH{1'b0}};
            end
            else begin
                gray_tx <= gray_fst_conv;
            end
        end
    end

    else begin
        always @(posedge tx_clk) begin
            if(rst) begin
                gray_tx <= {WIDTH{1'b0}};
            end
            else begin
                gray_tx <= gray_fst_conv;
            end
        end
    end
endgenerate

genvar i;
generate
    for(i = 0;i < WIDTH;i = i + 1) begin
        double_ff_sync ff2sync (.clk(rx_clk), .rst_n(~rst), .d(gray_tx[i]), .q(gray_rx[i]));
    end    
endgenerate

gray2bin #(.WIDTH(WIDTH)) second_conv (.gray(gray_rx), .bin(rx_data));

endmodule