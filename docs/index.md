# Communication fundamentals 

### Parallel vs Sequential

First, we need to understand how data are transmitted between devices.

There are two way to transmit data from one device to another device: parallel and sequential.

Parallel interface transafer data using mutiple wire (in the count of 2^n, where n is a whole number) at the same times. To explain, the binary, 0s and 1s, are each feeds into a wire and is receieve by another device.

Sequential inteface transfer data using single wire one bit at a time.

The pros of parallel is that it's straighforward and it's fast, unsurprising, you could send mutiple bits at the same time. The downside of using the parallel interface is that, in the world of microprocessor, having mutiple line is expensive. Each IO line is precious. Thus, 

### Synchronous serial vs Asynchronous serial

- synchronous serial: pair data line(s) with clock singal so all device on a synchrnous serial bus share common clock.

- asynchrnous serial: data is being transferred without external clock signal. Instead, we uses `data bits`, `synchronization bits`, `party bits`, and `baud rate` to sychronize the data. note that, in uart, there's both sender and receiver. thus, it's critical to make sure both devices on serial bus are configured to use the exact same protocols.

### Asychrounous serial rules

- `Baud rate` specifies how fast data is sent over serial line. It's usually expressed in units of `bits-per-seconds` (bps). the requirement is that both device has to operate on the same rate, and common braud rates is `9600 bps`. Other "standard baud" are 1200, 2400, 4800, 19200, 38400, 57600, 115200 bps. The higher the baud rate goes, the faster data is sent/received.

### Frame

A `frame` is single communication in UART. Frame are created by appending synchronization and parity bits to our data.

A typical UART frame is consists of: 

```
[start bit | 1 bit ] [data bits | 8 bits] [parity bit | 0 bits (optional)] [stop bits | 1 bit]
```

### Data chunk

The data bits from the frame could be set to anything from 5 to 9 bits, but the standard data size is 8 bits.

### Synchronization bits

The start and stop bits are used as synchronization bits. These bits are used to mark the beginning and end of a packet. Although there's always one start bit, the number of stop bits is configurable to either one or two (it's commonly left at a one).

### Parity Bit

The parity bit are used as error checking. parity bit is set depending on number of 1's inside the data chunk. The parity bit is set to 1 if the number of 1's inside data chunk is `odd`; Conversely, parity bit is set to 0 if the number of 1's inside the data chunk is `even`.  Given data byte `0b0101101`, this consist of odd number of 1`s, the parity bit should be set to 1. 

### Example: 9600 8N1

9600 8N1 - 9600 baud, 8 data bits, no parity, and 1 stop bits - is one of the more commonly used serial protocols.

Let say we are transmitting the ASCII characters 'O' and 'K', we would have created two packets of data. 

Given that the ascii value of `O` is `0b01001111`  and the value of 'K' is `0b01001011`. the two packets that's being tranmitted are the follow:

```
O packet: 0 11110010 1
K packet: 0 11010010 1
```

Since we are transfering at 9600 bps, the time spent holding each of those bits high or low is 1/9600 or 104 miu seconds per bit.

### Wiring hardware

A serial bus consist of two wires- one for sending data and another for receiving. As such, serial devices should have two serial pins. the receiver, RX, and transmitter, Tx. To explain, a device would have a RX and a TX.

The device is consider to be full-duplex if this device can send and recieve simultaneously. The device is consider to be `half-duplex` if it must take turns sending and receiving.

### Communication Protocols

- [UART](protocols/uart.md)


