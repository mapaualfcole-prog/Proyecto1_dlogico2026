module selector_display (
    input logic [1:0] producto_reg,
    input logic [11:0] vuelto,
    input logic mostrar_vuelto,


output logic [10:0] valor_display
);

always_comb begin

if (mostrar_vuelto == 1'b1) begin

valor_display = vuelto[10:0];

end

else begin

case (producto_reg)

2'b00: valor_display = 11'd1;
2'b01: valor_display = 11'd2;
2'b10: valor_display = 11'd3;

default: valor_display = 11'd0;

endcase

end

end

endmodule