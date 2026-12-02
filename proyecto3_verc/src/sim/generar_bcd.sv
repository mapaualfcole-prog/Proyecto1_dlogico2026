module generar_bcd;


integer archivo;
integer i;

integer miles;
integer centenas;
integer decenas;
integer unidades;

reg [15:0] numero_bcd;

initial begin

archivo = $fopen("bcdtable.txt", "w");

if (archivo == 0) begin
$display("Error al crear el archivo");
end

else begin

for (i = 0; i < 2048; i = i + 1) begin

miles = i / 1000;
centenas = (i / 100) % 10;
decenas = (i / 10) % 10;
unidades = i % 10;

numero_bcd = {
miles[3:0],
centenas[3:0],
decenas[3:0],
unidades[3:0]
};

$fdisplay(archivo, "%04h", numero_bcd);

end

$fclose(archivo);

$display("Tabla BCD creada correctamente");

end

$finish;

end

endmodule