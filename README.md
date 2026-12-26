# Asynchronous FIFO | SystemVerilog

[![Verification](https://github.com/hrushikeshgalagali/async-fifo-rtl/actions/workflows/ci.yml/badge.svg)](https://github.com/hrushikeshgalagali/async-fifo-rtl/actions/workflows/ci.yml)

Dual-clock FIFO design using Gray pointers, two-flop CDC synchronization and registered empty/full flags.

**Provenance:** New AI-assisted portfolio project prepared for study, extension and demonstration.

## Architecture
Write clock → dual-port memory ← read clock; Gray-coded pointers cross through two-stage synchronizers.

## Run and test
```sh
make ref
make sim  # requires Icarus Verilog
make random  # nine seeded configurations
make synth   # generic Yosys synthesis
```

## Scope and limitations
Mathematical Gray-code checks and Icarus Verilog directed RTL simulation passed on GitHub Actions. Generic Yosys synthesis and nine randomized scoreboard configurations passed. Target-hardware timing and memory inference remain unverified. Independent mid-stream reset not supported; both domains must reset together with synchronized release in hardware. CDC timing constraints and RAM inference must be verified for the target.

See [interview guide](docs/INTERVIEW.md). No claim of hardware deployment or personal authorship of AI-generated implementation.

## License
MIT for this new implementation. See LICENSE.

## Verification
See TEST_RESULTS.txt for local reference checks and the [successful RTL simulation run](https://github.com/hrushikeshgalagali/async-fifo-rtl/actions/runs/51906219347). The [expanded regression and synthesis run](https://github.com/hrushikeshgalagali/async-fifo-rtl/actions/runs/51907245908) passed all nine depth/seed combinations, transferring 4,329 words without mismatches. Yosys reported zero structural problems, with a warning that memory was mapped to registers. See [executed evidence](docs/VERIFICATION_RESULTS.md) and [verification strategy](docs/VERIFICATION.md).
