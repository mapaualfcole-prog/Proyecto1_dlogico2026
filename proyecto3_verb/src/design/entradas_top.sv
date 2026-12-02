
module entradas_top #(
    parameter N_DEB = 21
)(
    input logic clk,

    // Botones fisicos
    input logic s1_raw,
    input logic s2_raw,
    input logic start_raw,

    // DIP-switches
    input logic [1:0] dip_prod_raw,
    input logic [3:0] dip_coins_raw,

    // Salidas
    output logic reset,
    output logic [1:0] prod_sel,
    output logic [3:0] in_coins,
    output logic start_pulse,
    output logic restart_pulse
);

    logic start_db;
    logic restart_db;
    logic restart_in;

    // S1: reset global activo en bajo
    assign reset = ~s1_raw;

    // S2: restart normal activo en bajo
    assign restart_in = ~s2_raw;

    // Lectura de producto
    dip_producto u_producto (
        .clk(clk),
        .reset(reset),
        .dip_raw(dip_prod_raw),
        .prod_sel(prod_sel)
    );

    // Lectura de monedas
    dip_monedas u_monedas (
        .clk(clk),
        .reset(reset),
        .dip_raw(dip_coins_raw),
        .in_coins(in_coins)
    );

    // Antirrebote de START
    DeBounce #(.N(N_DEB)) u_start (
        .clk(clk),
        .n_reset(~reset),
        .button_in(start_raw),
        .DB_out(start_db)
    );

    // Antirrebote de RESTART
    DeBounce #(.N(N_DEB)) u_restart (
        .clk(clk),
        .n_reset(~reset),
        .button_in(restart_in),
        .DB_out(restart_db)
    );

    // Pulso de START
    detector_pulsos u_pulso_start (
        .clk(clk),
        .reset(reset),
        .senal_estable(start_db),
        .pulso(start_pulse)
    );

    // Pulso de RESTART
    detector_pulsos u_pulso_restart (
        .clk(clk),
        .reset(reset),
        .senal_estable(restart_db),
        .pulso(restart_pulse)
    );

endmodule
