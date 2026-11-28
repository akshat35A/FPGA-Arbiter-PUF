test:
	iverilog -g2012 -o test rtl/puf_fingerprint.v sim/tb_fingerprint.v
	vvp test
