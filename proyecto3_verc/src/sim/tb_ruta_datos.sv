
`timescale 1ns/1ps

module tb_ruta_datos;

    logic clk = 0;
    logic reset = 1;

    logic [1:0] prod_sel = 0;
    logic [3:0] in_coins = 0;

    logic cargar_datos = 0;
    logic disminuir_stock = 0;
    logic guardar_vuelto = 0;

    logic stock_disponible;
    logic cubre_precio;
    logic [2:0] agotado;
    logic [11:0] vuelto;

    logic [1:0] producto_reg;
    logic [11:0] credito_reg;
    logic [11:0] precio_reg;
    logic signed [11:0] diferencia;

    logic [1:0] stock_a, stock_b, stock_c;

    always #10 clk = ~clk;

    ruta_datos dut (
        .clk(clk),
        .reset(reset),
        .prod_sel(prod_sel),
        .in_coins(in_coins),
        .cargar_datos(cargar_datos),
        .disminuir_stock(disminuir_stock),
        .guardar_vuelto(guardar_vuelto),
        .stock_disponible(stock_disponible),
        .cubre_precio(cubre_precio),
        .agotado(agotado),
        .vuelto(vuelto),
        .producto_reg(producto_reg),
        .credito_reg(credito_reg),
        .precio_reg(precio_reg),
        .diferencia(diferencia),
        .stock_a(stock_a),
        .stock_b(stock_b),
        .stock_c(stock_c)
    );

    initial begin
        $dumpfile("ruta_datos.vcd");
        $dumpvars(0, tb_ruta_datos);

        // Inicializacion
        repeat (2) @(negedge clk);
        reset = 0;

        // Caso 1: C con cuatro monedas
        prod_sel = 2'b10;
        in_coins = 4'd4;
        cargar_datos = 1;
        @(negedge clk);
        cargar_datos = 0;

        #1;
        $display("C exacto: credito=%0d precio=%0d diferencia=%0d cubre=%b",
                 credito_reg, precio_reg, diferencia, cubre_precio);

        guardar_vuelto = 1;
        disminuir_stock = 1;
        @(negedge clk);
        guardar_vuelto = 0;
        disminuir_stock = 0;

        $display("Vuelto=%0d stock_C=%0d", vuelto, stock_c);

        // Caso 2: A con dos monedas
        prod_sel = 2'b00;
        in_coins = 4'd2;
        cargar_datos = 1;
        @(negedge clk);
        cargar_datos = 0;

        #1;
        $display("A sobrepago: diferencia=%0d cubre=%b",
                 diferencia, cubre_precio);

        guardar_vuelto = 1;
        disminuir_stock = 1;
        @(negedge clk);
        guardar_vuelto = 0;
        disminuir_stock = 0;

        $display("Vuelto=%0d stock_A=%0d", vuelto, stock_a);

        // Caso 3: C con tres monedas
        prod_sel = 2'b10;
        in_coins = 4'd3;
        cargar_datos = 1;
        @(negedge clk);
        cargar_datos = 0;

        #1;
        $display("C insuficiente: diferencia=%0d cubre=%b",
                 diferencia, cubre_precio);

        // No se entrega ni disminuye inventario
        $display("Stock C sigue en %0d", stock_c);

        // Caso 4: agotar el producto A
        // Ya se entrego una unidad de A en el caso 2.
        prod_sel = 2'b00;
        in_coins = 4'd2;
        cargar_datos = 1;
        @(negedge clk);
        cargar_datos = 0;

        repeat (2) begin
            disminuir_stock = 1;
            @(negedge clk);
            disminuir_stock = 0;
            @(negedge clk);
        end

        #1;
        $display("A agotado: stock_A=%0d agotado_A=%b disponible=%b",
                 stock_a, agotado[0], stock_disponible);

        #100;
        $finish;
    end

endmodule
