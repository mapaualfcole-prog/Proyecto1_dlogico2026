
module tabla_precios (
    input  logic [1:0] prod_sel,
    output logic [11:0] precio
);

    always_comb begin
        case (prod_sel)
            2'b00: precio = 12'd150;
            2'b01: precio = 12'd275;
            2'b10: precio = 12'd400;
            default: precio = 12'd0;
        endcase
    end

endmodule
