## Uart

This doc contains informations enough to undersand how to implement uart.

### Uart

A universal asynchronous receiver/transmitter (UART) is a block of circuitry responsible for implementing serial communication.

UARTs can exist as standalone integrated circuits (ICs), but they are more commonly implemented as integrated peripherals within larger chips, such as microcontrollers.

Uart is essentially a parallel-to-serial and serial-to-parallel converter with additional framing and timing logic. The parallel interface is for internal communication between the CPU and UART,while the serial interfae is for external comunication between devices.

- CPU -> UART: Parallel (8 bits at once)
- UART Tx -> UART RX: serial (one bit at a time)
- UART -> CPU: Parallel (8 bits at once)

This tradeoff is because CPU and UART are reside on the same chip and internal wires are relatively inexpensive, and parallel communication gives a reasonable cost. On the other side, between UARTs, we use a external communication method. This is because you would potentially need 8 tranmissions pins and addtional timing and control pins for a external parallel communication mtehod, and different physical wires can have different propogation delays. 

UART consist of both parallel and serial communication. It has 8 data bus, and three lines for control I/O. On the other hand, it also has two serial wires - RX and TX. 


UARTs are responsible for both sending and receiving serial data. To explain, on the transit side UART would create the data packet - appending sync and parity bits - and send that packet out of TX with precise timing (accordin to set baud rate). On the recieve end, the UART has to sample the RX line at rate according to expected baud rate, pick out the sync bits, and spit out the data.

