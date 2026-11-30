
module dip_producto (
    input logic clk,
    input logic reset,
    input logic [1:0] dip_raw,

    output logic [1:0] prod_sel
);

    logic [1:0] dip_ff1;
    logic [1:0] dip_ff2;

    // Sincronizacion de los switches
    always_ff @(posedge clk) begin
        if (reset) begin
            dip_ff1 <= 2'b00;
            dip_ff2 <= 2'b00;
        end
        else begin
            dip_ff1 <= dip_raw;
            dip_ff2 <= dip_ff1;
        end
    end

    // Salida del producto seleccionado
    assign prod_sel = dip_ff2;

endmodule
