
`timescale 1ns/1ps

module tb_entradas;

    logic clk;
    logic s1_raw;
    logic s2_raw;
    logic start_raw;

    logic [1:0] dip_prod_raw;
    logic [3:0] dip_coins_raw;

    logic reset;
    logic [1:0] prod_sel;
    logic [3:0] in_coins;
    logic start_pulse;
    logic restart_pulse;

    // Instancia del modulo principal
    entradas_top #(
        .N_DEB(10)
    ) dut (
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

    // Generacion del reloj
    always #10 clk = ~clk;

    initial begin

        // Valores iniciales
        clk = 0;

        // Botones activos en bajo: sin presionar = 1
        s1_raw = 1;
        s2_raw = 1;

        // START activo en alto: sin presionar = 0
        start_raw = 0;

        dip_prod_raw = 0;
        dip_coins_raw = 0;

        // Presionar y liberar reset global
        #100;
        s1_raw = 0;

        #100;
        s1_raw = 1;

        // Seleccionar producto B
        #100;
        dip_prod_raw = 2'b01;

        // Seleccionar dos monedas
        dip_coins_raw = 4'b0010;

        #100;

        // Presionar START
        start_raw = 1;

        #100000;
        start_raw = 0;

        // Presionar RESTART
        #100000;
        s2_raw = 0;

        #100000;
        s2_raw = 1;

        // Finalizar simulacion
        #100000;
        $finish;

    end

    initial begin
        $monitor(
            "Tiempo=%0t | Reset=%b | Producto=%b | Monedas=%b | START=%b | RESTART=%b",
            $time, reset, prod_sel, in_coins,
            start_pulse, restart_pulse
        );
    end

endmodule
