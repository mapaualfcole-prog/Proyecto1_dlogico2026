
module rom_reg #(
    parameter b = 32,
    parameter w = 4,
    parameter fileName = "bcdtable.txt"
)(
    input  wire [w-1:0] a,
    output wire [b-1:0] d
);

    reg [b-1:0] rom [0:(2**w)-1];

    initial begin
        $readmemh(fileName, rom);
    end

    assign d = rom[a];

endmodule
