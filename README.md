# Asynchronous FIFO | SystemVerilog

Dual-clock FIFO design using Gray pointers, two-flop CDC synchronization and registered empty/full flags.

**Provenance:** New AI-assisted portfolio project prepared for Hrushikesh Galagali to study, extend and demonstrate.

## Architecture
Write clock → dual-port memory ← read clock; Gray-coded pointers cross through two-stage synchronizers.

## Run and test
```sh
make ref
make sim  # requires Icarus Verilog
```

## Scope and limitations
Mathematical Gray-code checks executed; RTL simulation and synthesis pending tool availability. Independent mid-stream reset not supported; both domains must reset together with synchronized release in hardware. CDC timing constraints and RAM inference must be verified for the target.

See [interview guide](docs/INTERVIEW.md). No claim of hardware deployment or personal authorship of AI-generated implementation.

## License
MIT for this new implementation. See LICENSE.

## Verification
See TEST_RESULTS.txt for local run. CI configuration is prepared but has not been run on GitHub.
