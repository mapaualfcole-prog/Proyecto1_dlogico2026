
module DeBounce #(
    parameter N = 21
)(
    input clk,
    input n_reset,
    input button_in,
    output reg DB_out
);

    reg [N-1:0] q_reg;
    reg [N-1:0] q_next;

    reg DFF1, DFF2;

    wire q_add;
    wire q_reset;

    // Detectar cambios en la entrada
    assign q_reset = DFF1 ^ DFF2;

    // Contar mientras el contador no llegue al maximo
    assign q_add = ~q_reg[N-1];

    // Logica del contador
    always @(*) begin
        if (q_reset)
            q_next = 0;
        else if (q_add)
            q_next = q_reg + 1'b1;
        else
            q_next = q_reg;
    end

    // Sincronizacion y actualizacion del contador
    always @(posedge clk) begin
        if (n_reset == 1'b0) begin
            DFF1 <= 0;
            DFF2 <= 0;
            q_reg <= 0;
            DB_out <= 0;
        end
        else begin
            DFF1 <= button_in;
            DFF2 <= DFF1;
            q_reg <= q_next;

            if (q_reg[N-1])
                DB_out <= DFF2;
        end
    end

endmodule
