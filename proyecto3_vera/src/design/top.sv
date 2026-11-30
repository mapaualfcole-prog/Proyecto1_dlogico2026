
module top (
    input  logic clk,
    output logic clk_externo
);

    // Contador para dividir el reloj de 27 MHz
    logic [2:0] contador = 3'd0;

    // Reloj que se enviara a los 74HC163
    logic reloj = 1'b0;

    always_ff @(posedge clk) begin

        if (contador == 3'd6) begin
            contador <= 3'd0;
            reloj <= ~reloj;
        end
        else begin
            contador <= contador + 3'd1;
        end

    end

    assign clk_externo = reloj;

endmodule
