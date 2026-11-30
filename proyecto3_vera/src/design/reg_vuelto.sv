
module reg_vuelto (
    input  logic clk,
    input  logic reset,
    input  logic guardar_vuelto,
    input  logic [11:0] diferencia,

    output logic [11:0] vuelto
);

    always_ff @(posedge clk) begin
        if (reset)
            vuelto <= 12'd0;
        else if (guardar_vuelto)
            vuelto <= diferencia;
    end

endmodule
