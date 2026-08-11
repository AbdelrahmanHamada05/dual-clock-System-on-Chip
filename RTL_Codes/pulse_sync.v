module pulse_sync (
    input clk1, clk2, rst_n, pin, 
    output pout
);
    reg sync1, sync2;
    reg toggle;
    
    always @(posedge clk1 or negedge rst_n) begin
        if (!rst_n) begin
            toggle <= 1'b0;
        end 
        else if (pin) begin
            toggle <= ~toggle;
        end
    end

    always @(posedge clk2 or negedge rst_n) begin
        if (!rst_n) begin
            sync1 <= 1'b0;
            sync2 <= 1'b0;
        end 
        else begin
            sync1 <= toggle; 
            sync2 <= sync1;
        end
    end
    
    assign pout = sync1 ^ sync2;

endmodule