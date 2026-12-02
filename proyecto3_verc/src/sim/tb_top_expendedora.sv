
`timescale 1ns/1ps

module tb_top_expendedora;

    logic clk = 0;
    logic s1_raw = 1;
    logic s2_raw = 1;
    logic start_raw = 0;

    logic [1:0] dip_prod_raw = 0;
    logic [3:0] dip_coins_raw = 0;

    wire [6:0] seg;
    wire [3:0] dig_sel;
    wire [2:0] led_entrega;
    wire [2:0] led_agotado;
    wire led_devolucion;

    // Reloj de 27 MHz
    always #18.5185 clk = ~clk;

    // Instancia de la maquina completa
    top_expendedora #(
        .N_DEB(3),
        .N_REFRESH(6)
    ) DUT (
        .clk(clk),
        .s1_raw(s1_raw),
        .s2_raw(s2_raw),
        .start_raw(start_raw),
        .dip_prod_raw(dip_prod_raw),
        .dip_coins_raw(dip_coins_raw),
        .seg(seg),
        .dig_sel(dig_sel),
        .led_entrega(led_entrega),
        .led_agotado(led_agotado),
        .led_devolucion(led_devolucion)
    );

    // Pulsar START
    task iniciar_compra;
        begin
            start_raw = 1;
            repeat (20) @(negedge clk);
            start_raw = 0;
            repeat (20) @(negedge clk);
        end
    endtask

    // Pulsar RESTART (S2 activo en bajo)
    task reiniciar_compra;
        begin
            s2_raw = 0;
            repeat (20) @(negedge clk);
            s2_raw = 1;
            repeat (20) @(negedge clk);
        end
    endtask

    initial begin
        $dumpfile("top_expendedora.vcd");
        $dumpvars(0, tb_top_expendedora);

        // RESET GLOBAL
        s1_raw = 0;
        repeat (10) @(negedge clk);
        s1_raw = 1;
        repeat (20) @(negedge clk);

        // PRODUCTO A: 200 - 150 = 50
        dip_prod_raw = 2'b00;
        dip_coins_raw = 4'b0010;
        repeat (10) @(negedge clk);

        $display("Primera compra A");
        iniciar_compra();

        $display("Entrega = %b", led_entrega);
        $display("Vuelto = %0d", DUT.vuelto);
        $display("Stock A = %0d", DUT.stock_a);

        // SEGUNDA COMPRA A
        reiniciar_compra();
        iniciar_compra();

        $display("Segunda compra A");
        $display("Stock A = %0d", DUT.stock_a);

        // TERCERA COMPRA A
        reiniciar_compra();
        iniciar_compra();

        $display("Tercera compra A");
        $display("Stock A = %0d", DUT.stock_a);
        $display("Agotado = %b", led_agotado);

        // CUARTA COMPRA: DEBE RECHAZARSE
        reiniciar_compra();
        iniciar_compra();

        $display("Cuarta compra A (rechazada)");
        $display("Devolucion LED = %b",
                 led_devolucion);
        $display("Monto devuelto = %0d",
                 DUT.vuelto);

        repeat (20) @(negedge clk);

        $finish;
    end

endmodule
