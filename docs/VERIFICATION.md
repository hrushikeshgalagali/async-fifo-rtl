# Verification strategy

The original directed FIFO test exercises full and empty flags, wrapping and blocked writes. The randomized regression adds deterministic bursts on unequal clocks, independent write/read traffic, a reference scoreboard, overflow/underflow checks, and complete drain checks. It runs three seeds for each address width 2, 3 and 4 (depths 4, 8 and 16) with 16-bit data.

The clocks deliberately use non-coincident rising edges to avoid a testbench scheduling race. This helps test data ordering but does not model metastability, arbitrary phase relationship, jitter or hardware timing. The synthesizer is Yosys, using a generic target and structural checks; this does not prove safe CDC implementation or target RAM mapping.

For hardware integration: synchronize reset deassertion independently to each clock; reset both domains together before operation; constrain Gray pointer crossings using target-tool-supported bus-skew/max-delay constraints and keep first/second synchronizer stages identifiable. Confirm memory implementation and perform target-specific timing and CDC analysis. No board validation is claimed.

Run `make random` and `make synth`. The CI workflow reports executable results.
