## Uart

This doc contains informations enough to undersand how to implement uart.

### Uart

A universal asynchronous receiver/transmitter (UART) is a block of circuitry responsible for implementing serial communication.

UART consist of both parallel and serial communication. It has 8 data bus, and three lines for control I/O. On the other hand, it also has two serial wires - RX and TX.

UART does not exists as stand-alone integrated circuit. UART, instead, is type of integrated pheripheral, is usually part of a larger chip, such as microcontroller.

UARTs are responsible for both sending and receiving serial data. To explain, on the tramit sidem UART would create the data packet - appending sync and parity bits - and send that packet out of TX with precise timing (accordin to set baud rate). On the recieve end, the UART has to sample the RX line at rate according to expected baud rate, pick out the sync bits, and spit out the data.

