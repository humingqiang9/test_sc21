// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire A,      // Entrada 0
    input wire B,      // Entrada 1
    input wire S,      // Línea de selección
    output wire Y      // Salida
);

    // Implementación del multiplexor
    assign Y = S ? B : A;

endmodule