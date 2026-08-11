module double_ff_sync (
    input clk,
    input rst_n,
    input d,
    output q
);
    reg q1, q2;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q1 <= 0;
            q2 <= 0;
        end else begin
            q1 <= d;
            q2 <= q1;
        end
    end
    
    assign q = q2;
endmodule