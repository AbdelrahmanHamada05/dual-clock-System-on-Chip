module edge_detector (
    input clk,
    input rst_n,
    input d,
    output q
);
    reg delay;

    always @ (posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            delay <= 0;
        end else begin
            delay <= d;
        end
    end

    assign q = d & ~delay;

endmodule
