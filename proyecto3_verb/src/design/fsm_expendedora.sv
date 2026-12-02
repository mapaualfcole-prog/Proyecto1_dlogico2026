
module fsm_expendedora (
    input logic clk,
    input logic reset,
    input logic start_pulse,
    input logic restart_pulse,
    input logic stock_disponible,
    input logic cubre_precio,

    output logic cargar_datos,
    output logic disminuir_stock,
    output logic guardar_vuelto,
    output logic entrega_activa,
    output logic devolver,
    output logic [6:0] estado_debug
);

    // Codificacion One-Hot
    typedef enum logic [6:0] {
        REPOSO           = 7'b0000001,
        CARGAR           = 7'b0000010,
        VERIFICAR_STOCK  = 7'b0000100,
        VERIFICAR_PAGO   = 7'b0001000,
        ENTREGAR         = 7'b0010000,
        ESPERAR_RESTART  = 7'b0100000,
        DEVOLVER         = 7'b1000000
    } estado_t;

    logic [6:0] estado;
    logic [6:0] siguiente;

    // Registro de estado
    always_ff @(posedge clk) begin
        if (reset)
            estado <= REPOSO;
        else
            estado <= siguiente;
    end

    // Ecuaciones de siguiente estado
    always_comb begin

        siguiente[0] =
            (estado[0] & ~start_pulse) |
            (estado[5] & restart_pulse) |
             estado[6];

        siguiente[1] =
            estado[0] & start_pulse;

        siguiente[2] =
            estado[1];

        siguiente[3] =
            estado[2] & stock_disponible;

        siguiente[4] =
            estado[3] & cubre_precio;

        siguiente[5] =
            estado[4] |
            (estado[5] & ~restart_pulse);

        siguiente[6] =
            (estado[2] & ~stock_disponible) |
            (estado[3] & ~cubre_precio);

    end

    // Salidas Moore
    always_comb begin
        cargar_datos     = estado[1];
        disminuir_stock = estado[4];
        guardar_vuelto  = estado[4];
        entrega_activa  = estado[5];
        devolver        = estado[6];
    end

    // Visualizar el estado en simulacion
    assign estado_debug = estado;

endmodule
