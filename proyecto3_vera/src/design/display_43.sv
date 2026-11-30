module display_43 #(
    parameter integer N_REFRESH = 16
)(
    input logic clk,
    input logic reset,


input logic [1:0] producto_reg,
input logic [11:0] vuelto,
input logic mostrar_vuelto,

output logic [7:0] segmentos_cc,
output logic [3:0] digitos_cc
);

logic [10:0] valor_bin;
logic [15:0] valor_bcd;

logic [15:0] bcd_reg;

logic [3:0] hex3, hex2, hex1, hex0;

logic [3:0] an_bajo;
logic [7:0] sseg_bajo;

// Seleccion del dato que se va a mostrar
selector_display u_selector (
.producto_reg(producto_reg),
.vuelto(vuelto),
.mostrar_vuelto(mostrar_vuelto),
.valor_display(valor_bin)
);

// Conversion de binario a BCD mediante ROM
bcd_converter #(
.N(11),
.M(16)
) u_bcd (
.input_bin(valor_bin),
.output_bcd(valor_bcd)
);

// Registro del resultado BCD
always_ff @(posedge clk or posedge reset) begin

if (reset)
bcd_reg <= 16'h0000;

else
bcd_reg <= valor_bcd;

end

// Separacion de los cuatro digitos
always_comb begin

hex0 = bcd_reg[3:0];
hex1 = bcd_reg[7:4];
hex2 = bcd_reg[11:8];
hex3 = bcd_reg[15:12];

// Eliminar ceros a la izquierda
if (bcd_reg[15:12] == 0)
hex3 = 4'hB;

if (bcd_reg[15:8] == 0)
hex2 = 4'hB;

if (bcd_reg[15:4] == 0)
hex1 = 4'hB;

end

// Refresco de los cuatro displays
disp_hex_mux #(
.N(N_REFRESH)
) u_display (
.clk(clk),
.reset(reset),

.hex3(hex3),
.hex2(hex2),
.hex1(hex1),
.hex0(hex0),

.dp_in(4'b1111),

.an(an_bajo),
.sseg(sseg_bajo)
);

// Adaptacion para salidas activas en alto
assign segmentos_cc = ~sseg_bajo;
assign digitos_cc = ~an_bajo;

endmodule