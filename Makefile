sim:
	iverilog -g2012 -s tb -o fifo.out rtl/async_fifo.sv tb/tb.sv
	vvp fifo.out
ref:
	python -m unittest -v
