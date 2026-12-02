
`timescale 1ns/1ps

module tb_fsm_expendedora;

    logic clk = 0;
    logic reset = 1;
    logic start_pulse = 0;
    logic restart_pulse = 0;
    logic stock_disponible = 1;
    logic cubre_precio = 1;

    logic cargar_datos;
    logic disminuir_stock;
    logic guardar_vuelto;
    logic entrega_activa;
    logic devolver;
    logic [6:0] estado_debug;

    always #10 clk = ~clk;

    fsm_expendedora dut (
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

    initial begin
        $dumpfile("fsm.vcd");
        $dumpvars(0, tb_fsm_expendedora);

        // Inicializar
        repeat (2) @(negedge clk);
        reset = 0;

        // Caso 1: producto disponible y pago suficiente
        start_pulse = 1;
        @(negedge clk);
        start_pulse = 0;

        repeat (5) @(negedge clk);

        // Reiniciar compra sin borrar inventario
        restart_pulse = 1;
        @(negedge clk);
        restart_pulse = 0;

        // Caso 2: pago insuficiente
        cubre_precio = 0;
        @(negedge clk);
        start_pulse = 1;
        @(negedge clk);
        start_pulse = 0;

        repeat (5) @(negedge clk);

        // Caso 3: producto agotado
        cubre_precio = 1;
        stock_disponible = 0;
        start_pulse = 1;
        @(negedge clk);
        start_pulse = 0;

        repeat (5) @(negedge clk);
        $finish;
    end

    initial begin
        $monitor(
            "t=%0t estado=%07b cargar=%b disminuir=%b vuelto=%b entrega=%b devolver=%b",
            $time, estado_debug, cargar_datos,
            disminuir_stock, guardar_vuelto,
            entrega_activa, devolver
        );
    end

endmodule
