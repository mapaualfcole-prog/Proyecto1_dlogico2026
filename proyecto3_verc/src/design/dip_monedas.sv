
module dip_monedas (
    input logic clk,
    input logic reset,
    input logic [3:0] dip_raw,

    output logic [3:0] in_coins
);

    logic [3:0] dip_ff1;
    logic [3:0] dip_ff2;

    // Sincronizacion de los switches
    always_ff @(posedge clk) begin
        if (reset) begin
            dip_ff1 <= 4'b0000;
            dip_ff2 <= 4'b0000;
        end
        else begin
            dip_ff1 <= dip_raw;
            dip_ff2 <= dip_ff1;
        end
    end

    // Cantidad de monedas seleccionadas
    assign in_coins = dip_ff2;

endmodule
