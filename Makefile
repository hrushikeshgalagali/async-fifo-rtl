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
