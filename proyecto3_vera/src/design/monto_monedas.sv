
module monto_monedas (
    input  logic [3:0] in_coins,
    output logic [11:0] monto
);

    assign monto = {8'b0, in_coins} * 12'd100;

endmodule
