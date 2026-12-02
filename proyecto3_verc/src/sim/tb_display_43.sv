`timescale 1ns/1ps


module tb_display_43;

logic clk = 0;
logic reset = 1;

logic [1:0] producto_reg;
logic [11:0] vuelto;
logic mostrar_vuelto;

wire [7:0] segmentos_cc;
wire [3:0] digitos_cc;

always #10 clk = ~clk;

display_43 #(
.N_REFRESH(5)
) dut (
.clk(clk),
.reset(reset),
.producto_reg(producto_reg),
.vuelto(vuelto),
.mostrar_vuelto(mostrar_vuelto),
.segmentos_cc(segmentos_cc),
.digitos_cc(digitos_cc)
);

initial begin

$dumpfile("display_43.vcd");
$dumpvars(0, tb_display_43);

producto_reg = 0;
vuelto = 0;
mostrar_vuelto = 0;

repeat (2) @(negedge clk);
reset = 0;

// Mostrar producto A
producto_reg = 2'b00;
repeat (3) @(negedge clk);
$display("Producto A: BCD = %h", dut.bcd_reg);

// Mostrar producto B
producto_reg = 2'b01;
repeat (3) @(negedge clk);
$display("Producto B: BCD = %h", dut.bcd_reg);

// Mostrar producto C
producto_reg = 2'b10;
repeat (3) @(negedge clk);
$display("Producto C: BCD = %h", dut.bcd_reg);

// Mostrar vuelto de cero
mostrar_vuelto = 1;
vuelto = 12'd0;
repeat (3) @(negedge clk);
$display("Vuelto 0: BCD = %h", dut.bcd_reg);

// Mostrar vuelto de 50
vuelto = 12'd50;
repeat (3) @(negedge clk);
$display("Vuelto 50: BCD = %h", dut.bcd_reg);

// Mostrar vuelto de 1350
vuelto = 12'd1350;
repeat (3) @(negedge clk);
$display("Vuelto 1350: BCD = %h", dut.bcd_reg);

repeat (20) @(negedge clk);

$finish;

end

endmodule