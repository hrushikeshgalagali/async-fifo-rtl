sim:
	iverilog -g2012 -s tb -o fifo.out rtl/async_fifo.sv tb/tb.sv
	vvp fifo.out
ref:
	python -m unittest -v

.PHONY: sim ref random synth
random:
	@set -e; for aw in 2 3 4; do \
		iverilog -g2012 -s tb_random -Ptb_random.AW=$$aw -o fifo_random.out rtl/async_fifo.sv tb/tb_random.sv; \
		for seed in 17 42 2026; do vvp fifo_random.out +seed=$$seed; done; \
	done
synth:
	yosys -Q -T -p 'read_verilog -sv rtl/async_fifo.sv; hierarchy -check -top async_fifo; synth -top async_fifo; check -assert; stat'

.PHONY: formal fpga
formal:
	mkdir -p build/formal
	yosys -Q -T -p 'read_verilog -formal -sv rtl/async_fifo.sv formal/fifo_formal.sv; prep -top fifo_formal; flatten; memory_map; clk2fflogic; opt; write_smt2 -wires build/formal/fifo.smt2' > build/formal/yosys.log
	yosys-smtbmc -s z3 -t 48 --dump-vcd build/formal/counterexample.vcd build/formal/fifo.smt2
	yosys-smtbmc -s z3 -c -t 64 --dump-vcd build/formal/cover%.vcd build/formal/fifo.smt2

# Educational device target only; no board pin mapping or CDC timing sign-off.
fpga:
	mkdir -p build/fpga
	yosys -Q -T -p 'read_verilog -sv rtl/async_fifo.sv; synth_ice40 -top async_fifo -json build/fpga/fifo.json; stat' > build/fpga/synthesis.log
	nextpnr-ice40 --hx8k --package ct256 --json build/fpga/fifo.json --asc build/fpga/fifo.asc --pcf-allow-unconstrained --freq 12 --seed 7 --report build/fpga/timing.json
	icepack build/fpga/fifo.asc build/fpga/fifo.bin
