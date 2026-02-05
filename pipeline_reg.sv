module pipeline_reg #(
    parameter DATA_WIDTH = 32
)(
    input  logic                   clk,
    input  logic                   reset_n,

    // Input interface
    input  logic                   in_valid,
    output logic                   in_ready,
    input  logic [DATA_WIDTH-1:0]  in_data,

    // Output interface
    output logic                   out_valid,
    input  logic                   out_ready,
    output logic [DATA_WIDTH-1:0]  out_data
);

    // Ready when buffer is empty or output is consuming data
    assign in_ready = !out_valid || (out_valid && out_ready);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            out_valid <= 1'b0;
            out_data  <= '0;
        end else begin
            // Output handshake: data consumed
            if (out_valid && out_ready) begin
                out_valid <= 1'b0;
            end

            // Input handshake: accept new data
            if (in_valid && in_ready) begin
                out_valid <= 1'b1;
                out_data  <= in_data;
            end
        end
    end

endmodule
