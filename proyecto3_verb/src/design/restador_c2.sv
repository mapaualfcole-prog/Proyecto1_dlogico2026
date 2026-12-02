
module restador_c2 (
    input  logic [11:0] credito,
    input  logic [11:0] precio,

    output logic signed [11:0] diferencia,
    output logic cubre_precio
);

    assign diferencia =
        $signed(credito) + $signed(~precio) + 12'sd1;

    assign cubre_precio = ~diferencia[11];

endmodule
