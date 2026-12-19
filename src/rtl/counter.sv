module counter #(
   parameter int WIDTH = 16
)(

    input logic 		clk,
    input logic   		reset,

    input logic 		start,
    input logic[WIDTH - 1: 0]   duration,

    output logic busy,
    output logic done
);
    // TODO: implementation
endmodule
