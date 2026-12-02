
module top_expendedora #(
    parameter integer N_DEB = 21,
    parameter integer N_REFRESH = 16
)(
    input logic clk,

    // Botones
    input logic s1_raw,
    input logic s2_raw,
    input logic start_raw,

    // DIP-switches
    input logic [1:0] dip_prod_raw,
    input logic [3:0] dip_coins_raw,

    // Display
    output logic [6:0] seg,
    output logic [3:0] dig_sel,

    // LEDs
    output logic [2:0] led_entrega,
    output logic [2:0] led_agotado,
    output logic led_devolucion
);

    // ======================================
    // SENALES INTERNAS
    // ======================================

    logic reset;

    logic [1:0] prod_sel;
    logic [3:0] in_coins;

    logic start_pulse;
    logic restart_pulse;

    logic cargar_datos;
    logic disminuir_stock;
    logic guardar_vuelto;

    logic entrega_activa;
    logic devolver;

    logic stock_disponible;
    logic cubre_precio;

    logic [2:0] agotado;
    logic [11:0] vuelto;

    logic [1:0] producto_reg;
    logic [11:0] credito_reg;
    logic [11:0] precio_reg;

    logic signed [11:0] diferencia;

    logic [1:0] stock_a;
    logic [1:0] stock_b;
    logic [1:0] stock_c;

    logic [6:0] estado_debug;

    logic [7:0] segmentos_cc;
    logic [3:0] digitos_cc;

    logic mostrar_vuelto_reg;
    logic devolucion_latch;


    // ======================================
    // 1. ENTRADAS
    // ======================================

    entradas_top #(
        .N_DEB(N_DEB)
    ) u_entradas (
        .clk(clk),

        .s1_raw(s1_raw),
        .s2_raw(s2_raw),
        .start_raw(start_raw),

        .dip_prod_raw(dip_prod_raw),
        .dip_coins_raw(dip_coins_raw),

        .reset(reset),
        .prod_sel(prod_sel),
        .in_coins(in_coins),

        .start_pulse(start_pulse),
        .restart_pulse(restart_pulse)
    );


    // ======================================
    // 2. FSM EXPENDEDORA
    // ======================================

    fsm_expendedora u_fsm (
        .clk(clk),
        .reset(reset),

        .start_pulse(start_pulse),
        .restart_pulse(restart_pulse),

        .stock_disponible(stock_disponible),
        .cubre_precio(cubre_precio),

        .cargar_datos(cargar_datos),
        .disminuir_stock(disminuir_stock),
        .guardar_vuelto(guardar_vuelto),

        .entrega_activa(entrega_activa),
        .devolver(devolver),

        .estado_debug(estado_debug)
    );


    // ======================================
    // 3. RUTA DE DATOS
    // ======================================

    ruta_datos u_ruta_datos (
        .clk(clk),
        .reset(reset),

        .prod_sel(prod_sel),
        .in_coins(in_coins),

        .cargar_datos(cargar_datos),
        .disminuir_stock(disminuir_stock),
        .guardar_vuelto(guardar_vuelto),
        .devolver(devolver),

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


    // ======================================
    // 4. CONTROL DEL DISPLAY Y DEVOLUCION
    // ======================================

    always_ff @(posedge clk) begin

        if (reset) begin
            mostrar_vuelto_reg <= 1'b0;
            devolucion_latch <= 1'b0;
        end

        else begin

            // Limpiar indicadores al comenzar
            // otra operacion o presionar restart
            if (start_pulse || restart_pulse) begin
                mostrar_vuelto_reg <= 1'b0;
                devolucion_latch <= 1'b0;
            end

            else begin

                // Mostrar vuelto tras compra
                // exitosa o rechazada
                if (guardar_vuelto || devolver)
                    mostrar_vuelto_reg <= 1'b1;

                // Mantener encendido el LED
                // cuando se devuelve dinero
                if (devolver)
                    devolucion_latch <= 1'b1;

            end

        end

    end


    // ======================================
    // 5. DISPLAY DE SIETE SEGMENTOS
    // ======================================

    display_43 #(
        .N_REFRESH(N_REFRESH)
    ) u_display (
        .clk(clk),
        .reset(reset),

        .producto_reg(producto_reg),
        .vuelto(vuelto),
        .mostrar_vuelto(mostrar_vuelto_reg),

        .segmentos_cc(segmentos_cc),
        .digitos_cc(digitos_cc)
    );

    // Segmentos activos en alto
    assign seg = segmentos_cc[6:0];

    // Digitos activos en alto
    assign dig_sel = digitos_cc;


    // ======================================
    // 6. LEDS DE ENTREGA
    // ======================================

    always_comb begin

        led_entrega = 3'b000;

        if (entrega_activa) begin

            case (producto_reg)

                2'b00:
                    led_entrega = 3'b001;

                2'b01:
                    led_entrega = 3'b010;

                2'b10:
                    led_entrega = 3'b100;

                default:
                    led_entrega = 3'b000;

            endcase

        end

    end


    // ======================================
    // 7. LEDS DE AGOTADO
    // ======================================

    assign led_agotado = agotado;


    // ======================================
    // 8. LED DE DEVOLUCION
    // ======================================

    assign led_devolucion = devolucion_latch;

endmodule
