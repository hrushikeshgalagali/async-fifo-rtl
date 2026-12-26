# Interview guide

## One-minute overview
Dual-clock FIFO design using Gray pointers, two-flop CDC synchronization and registered empty/full flags. The system is organized around write clock → dual-port memory ← read clock; gray-coded pointers cross through two-stage synchronizers. Testing is focused on observable behavior and boundary conditions. Mathematical Gray-code checks executed; RTL simulation and synthesis pending tool availability. Independent mid-stream reset not supported; both domains must reset together with synchronized release in hardware. CDC timing constraints and RAM inference must be verified for the target.

## Discussion questions
- Why Gray code? One bit changes per sequential pointer increment.
- Why invert two MSBs? Distinguish one full buffer distance in reflected Gray code.
- How are metastability and reset release handled? Synchronizers reduce risk, not eliminate it.
