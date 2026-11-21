# RTL-to-GDSII Implementation of an Error-Detecting Packet Transceiver

**Course:** ASIC Design and Automation (ECE 413s / ECE 418s / ECE 422, CSE 416s / CSE 419s), Fall 2026
**Institution:** Ain Shams University, Faculty of Engineering, ECE Dept.
**Flow:** Synopsys ASIC flow, 45nm PDK

## Overview

This project designs, verifies and implements a complete physical-layer **15-bit fixed-frame Hamming (15,11) transceiver**, from RTL to GDSII.

The transmitter wraps an 11-bit payload into a 2-word packet and appends systematic Hamming (15,11) parity bits to each word. The receiver decodes incoming frames and **detects** single- and double-bit errors. No error correction is required.

## Specification

### Codeword format

Every active word on the 15-bit link uses systematic form: data in the MSBs, parity in the LSBs.

```
Codeword[14:0] = { DATA[10:0], P3, P2, P1, P0 }
```

### TX parity equations

```
P3 = D0 ^ D1 ^ D2 ^ D4 ^ D6 ^ D7 ^ D10
P2 = D2 ^ D3 ^ D4 ^ D5 ^ D7 ^ D9 ^ D10
P1 = D1 ^ D2 ^ D3 ^ D4 ^ D6 ^ D8 ^ D9
P0 = D0 ^ D1 ^ D2 ^ D3 ^ D5 ^ D7 ^ D8
```

### RX error detection

The receiver recomputes parity from `DATA[10:0]` and XORs it with the received `PARITY[3:0]` to form the 4-bit syndrome `S[3:0]`.

| Syndrome | Result |
|---|---|
| `S == 4'b0000` | Word is valid (`word_err = 0`) |
| `S != 4'b0000` | Error detected (`word_err = 1`) |

### Packet framing

The link (`tx_link_out[14:0]` / `rx_link_in[14:0]`) is a continuous synchronous stream. When idle, the transmitter drives `15'h0000`. When triggered by `tx_start`, it sends **2 consecutive 15-bit words**:

| Cycle | Field | Codeword[14:4] (Data) | Codeword[3:0] (Parity) | Description |
|---|---|---|---|---|
| Idle | IDLE | `11'h000` | `4'h0` | No active frame |
| Word 0 | HDR | `11'h7EB` | `P(11'h7EB)` | Start-of-Frame synchronization header |
| Word 1 | PAYLOAD | `tx_data[10:0]` | `P(tx_data)` | Single 11-bit user payload |

## Architecture

```
                 +--------------------------------------+
  tx_start ----->|  TX                                  |
  tx_data[10:0] ->|  - TX FSM                           |----> tx_link_out[14:0]
  tx_busy <------|  - TX framing                        |
                 |  - Parity generator                  |
                 +--------------------------------------+
                 +--------------------------------------+
  rx_data[10:0] <|  RX                                  |
  rx_valid <-----|  - RX FSM                            |<---- rx_link_in[14:0]
  rx_error <-----|  - Header decoder                    |
                 |  - Parity check                      |
                 +--------------------------------------+
                          ^ clk        ^ rst_n
```

### Top-level ports

| Port | Dir | Width | Description |
|---|---|---|---|
| `clk` | in | 1 | Clock |
| `rst_n` | in | 1 | Active-low reset |
| `tx_start` | in | 1 | Triggers packet transmission |
| `tx_data` | in | 11 | Payload to transmit |
| `tx_busy` | out | 1 | High whenever the TX is transmitting |
| `tx_link_out` | out | 15 | Encoded link output |
| `rx_link_in` | in | 15 | Encoded link input |
| `rx_data` | out | 11 | Captured payload |
| `rx_valid` | out | 1 | Header or payload received without error |
| `rx_error` | out | 1 | Header or payload parity error |

### Transmitter (TX + parity generator)

- Implements the TX FSM.
- Reads `tx_data` when `tx_start` is asserted, outputs the encoded header on cycle 1 and the encoded payload on cycle 2.
- Returns to `TX_IDLE` after transmission if `tx_start` is de-asserted.
- `tx_busy` is asserted whenever the TX is transmitting.

### Receiver (RX + header decoder + syndrome checker)

- Implements the RX FSM.
- Monitors `rx_link_in`. If the header is detected with correct parity, the RX is ready for data and `rx_valid` is asserted. If the header parity is wrong, `rx_error` is asserted.
- After header detection, captures `rx_data`, checks the data parity bits, and asserts `rx_error` on an error or `rx_valid` otherwise.
- After the data word, returns to monitoring for the next packet.

## Test cases

The verification strategy covers at least:

- Normal clean packet transmission
- 1-bit error in the header
- 1-bit error in the payload
- 2-bit errors in either the header or the payload
- Payload equal to the header, without false triggering

## Design notes and assumptions

These points are not stated explicitly in the spec and reflect this team's interpretation:

- The TX is a Moore FSM (`IDLE`, `WORD_0`, `WORD_1`), so `tx_busy` goes high one cycle after `tx_start` is sampled.
- `tx_data` is latched when a packet starts, so the payload stays stable if `tx_data` changes mid-packet.
- A packet is always completed once started. `tx_start` is checked at the end of `WORD_1`: if it is still asserted, a new packet begins, otherwise the TX returns to `IDLE`.
- The header codeword is `{11'h7EB, 4'b1110}` (`15'h7EBE`).
- The RX looks for the header only in its "wait for header" state, so a payload equal to `11'h7EB` is treated as data and does not trigger a new frame.
- Reset is active low (`rst_n`) and synchronous.

## References

1. _Add every source used for the design._
