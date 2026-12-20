module uart (

    // CPU <-> UARTS
    input logic[7:0] cpu2uart,
    output logic     cpu2uart_ready,
    input logic      cpu2uart_valid,

    output logic[7:0] uart2cpu,
    input logic       uart2cpu_ready,
    output logic      uart2cpu_valid,

    // UARTS <-> UARTS
    output logic uart_tx,
    input logic  uart_rx,

    // control
    input logic clk,
    input logic reset
);
    initial begin
        $display("uart");
    end
endmodule
