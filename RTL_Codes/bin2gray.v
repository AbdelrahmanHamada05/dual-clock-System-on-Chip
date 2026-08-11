module bin2gray #(parameter WIDTH = 8) (
    input [WIDTH-1:0] bin,
    output [WIDTH-1:0] gray
);
    assign gray[WIDTH-1] = bin[WIDTH-1];
    
    genvar i;
    generate
        for (i = 0; i < WIDTH-1; i = i + 1) begin : gen_bin2gray
            assign gray[i] = bin[i+1] ^ bin[i];
        end
    endgenerate
endmodule