// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire a,       // Entrada 0
    input wire b,       // Entrada 1
    input wire sel,     // Seleccionador
    output wire y       // Salida
);

    // Asignación de salida basada en la señal de selección
    assign y = sel ? b : a;

endmodule