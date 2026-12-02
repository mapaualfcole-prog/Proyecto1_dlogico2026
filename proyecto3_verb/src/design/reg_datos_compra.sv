
module reg_datos_compra (
    input  logic clk,
    input  logic reset,
    input  logic cargar_datos,

    input  logic [1:0] prod_sel,
    input  logic [11:0] precio,
    input  logic [11:0] monto,

    output logic [1:0] producto_reg,
    output logic [11:0] precio_reg,
    output logic [11:0] credito_reg
);

    always_ff @(posedge clk) begin
        if (reset) begin
            producto_reg <= 2'b00;
            precio_reg   <= 12'd0;
            credito_reg  <= 12'd0;
        end
        else if (cargar_datos) begin
            producto_reg <= prod_sel;
            precio_reg   <= precio;
            credito_reg  <= monto;
        end
    end

endmodule
