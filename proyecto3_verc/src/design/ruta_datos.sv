
module ruta_datos (
    input logic clk,
    input logic reset,

    input logic [1:0] prod_sel,
    input logic [3:0] in_coins,

    input logic cargar_datos,
    input logic disminuir_stock,
    input logic guardar_vuelto,
    input logic devolver,

    output logic stock_disponible,
    output logic cubre_precio,

    output logic [2:0] agotado,
    output logic [11:0] vuelto,

    output logic [1:0] producto_reg,
    output logic [11:0] credito_reg,
    output logic [11:0] precio_reg,
    output logic signed [11:0] diferencia,

    output logic [1:0] stock_a,
    output logic [1:0] stock_b,
    output logic [1:0] stock_c
);

    logic [11:0] precio;
    logic [11:0] monto;

    // Tabla de precios
    tabla_precios u_precios (
        .prod_sel(prod_sel),
        .precio(precio)
    );

    // Conversion de monedas a colones
    monto_monedas u_monedas (
        .in_coins(in_coins),
        .monto(monto)
    );

    // Registro de los datos de compra
    reg_datos_compra u_registros (
        .clk(clk),
        .reset(reset),
        .cargar_datos(cargar_datos),

        .prod_sel(prod_sel),
        .precio(precio),
        .monto(monto),

        .producto_reg(producto_reg),
        .precio_reg(precio_reg),
        .credito_reg(credito_reg)
    );

    // Restador mediante complemento a dos
    restador_c2 u_restador (
        .credito(credito_reg),
        .precio(precio_reg),
        .diferencia(diferencia),
        .cubre_precio(cubre_precio)
    );

    // Registro del vuelto o devolucion
    reg_vuelto u_vuelto (
        .clk(clk),
        .reset(reset),

        .cargar_datos(cargar_datos),
        .guardar_vuelto(guardar_vuelto),
        .devolver(devolver),

        .credito(credito_reg),
        .diferencia(diferencia),

        .vuelto(vuelto)
    );

    // Control del inventario
    inventario u_inventario (
        .clk(clk),
        .reset(reset),

        .disminuir_stock(disminuir_stock),
        .producto(producto_reg),

        .stock_disponible(stock_disponible),
        .agotado(agotado),

        .stock_a(stock_a),
        .stock_b(stock_b),
        .stock_c(stock_c)
    );

endmodule
