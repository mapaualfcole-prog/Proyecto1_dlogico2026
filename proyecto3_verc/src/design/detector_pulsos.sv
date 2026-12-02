
module detector_pulsos (
    input logic clk,
    input logic reset,
    input logic senal_estable,

    output logic pulso
);

    logic senal_anterior;

    always_ff @(posedge clk) begin
        if (reset) begin
            senal_anterior <= 0;
        end
        else begin
            senal_anterior <= senal_estable;
        end
    end

    // Detectar el cambio de 0 a 1
    assign pulso = senal_estable & ~senal_anterior;

endmodule
