// Módulo Multiplexor 2:1 en Verilog
module mux_2to1 (
    input  wire a,      // Entrada 0
    input  wire b,      // Entrada 1
    input  wire sel,    // Señal de selección
    output wire out     // Salida
);

    // Lógica del multiplexor: si sel=0, out=a; si sel=1, out=b
    assign out = (sel == 1'b0) ? a : b;

endmodule
