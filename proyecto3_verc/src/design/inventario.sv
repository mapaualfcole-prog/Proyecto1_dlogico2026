
module inventario (
    input  logic clk,
    input  logic reset,
    input  logic disminuir_stock,
    input  logic [1:0] producto,

    output logic stock_disponible,
    output logic [2:0] agotado,
    output logic [1:0] stock_a,
    output logic [1:0] stock_b,
    output logic [1:0] stock_c
);

    always_ff @(posedge clk) begin
        if (reset) begin
            stock_a <= 2'd3;
            stock_b <= 2'd3;
            stock_c <= 2'd3;
        end
        else if (disminuir_stock) begin
            case (producto)
                2'b00:
                    if (stock_a != 0)
                        stock_a <= stock_a - 1'b1;

                2'b01:
                    if (stock_b != 0)
                        stock_b <= stock_b - 1'b1;

                2'b10:
                    if (stock_c != 0)
                        stock_c <= stock_c - 1'b1;

                default: ;
            endcase
        end
    end

    assign agotado[0] = (stock_a == 0);
    assign agotado[1] = (stock_b == 0);
    assign agotado[2] = (stock_c == 0);

    always_comb begin
        case (producto)
            2'b00: stock_disponible = ~agotado[0];
            2'b01: stock_disponible = ~agotado[1];
            2'b10: stock_disponible = ~agotado[2];
            default: stock_disponible = 1'b0;
        endcase
    end

endmodule

