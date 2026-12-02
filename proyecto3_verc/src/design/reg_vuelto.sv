
module reg_vuelto (
    input  logic clk,
    input  logic reset,
    input  logic cargar_datos,
    input  logic guardar_vuelto,
    input  logic devolver,

    input  logic [11:0] credito,
    input  logic signed [11:0] diferencia,

    output logic [11:0] vuelto
);

    always_ff @(posedge clk) begin

        if (reset)
            vuelto <= 12'd0;
        // Limpiar el vuelto de la compra anterior
        else if (cargar_datos)
            vuelto <= 12'd0;
        // Compra rechazada: devolver el credito
        else if (devolver)
            vuelto <= credito;
        // Compra exitosa: guardar la diferencia
        else if (guardar_vuelto)
            vuelto <= diferencia[11] ?
                      12'd0 : $unsigned(diferencia);

    end

endmodule
