
`timescale 1ns/1ps

module testbench;

    reg clk;
    wire clk_externo;

    // Instancia del modulo principal
    top DUT (
        .clk(clk),
        .clk_externo(clk_externo)
    );

    // Reloj de 27 MHz aproximadamente
    initial begin
        clk = 1'b0;
        forever #18.5185 clk = ~clk;
    end

    // Simulacion
    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        // Ejecutar durante 10 microsegundos
        #10000;

        $finish;

    end

endmodule
