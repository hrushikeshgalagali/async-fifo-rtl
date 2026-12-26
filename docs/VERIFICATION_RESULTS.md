# Executed verification — 26 December 2026

[GitHub Actions run](https://github.com/hrushikeshgalagali/async-fifo-rtl/actions/runs/51907245908), commit `c618081d1ad72e8ab93d666e4e28eaca7545df45`.

```
FIFO random PASS AW=2 DW=16 seed=17 writes=384 reads=384 blocked_w=661 blocked_r=366
FIFO random PASS AW=2 DW=16 seed=42 writes=402 reads=402 blocked_w=559 blocked_r=363
FIFO random PASS AW=2 DW=16 seed=2026 writes=390 reads=390 blocked_w=585 blocked_r=362
FIFO random PASS AW=3 DW=16 seed=17 writes=474 reads=474 blocked_w=571 blocked_r=276
FIFO random PASS AW=3 DW=16 seed=42 writes=477 reads=477 blocked_w=484 blocked_r=288
FIFO random PASS AW=3 DW=16 seed=2026 writes=469 reads=469 blocked_w=506 blocked_r=283
FIFO random PASS AW=4 DW=16 seed=17 writes=580 reads=580 blocked_w=465 blocked_r=170
FIFO random PASS AW=4 DW=16 seed=42 writes=582 reads=582 blocked_w=379 blocked_r=183
FIFO random PASS AW=4 DW=16 seed=2026 writes=571 reads=571 blocked_w=404 blocked_r=181
```

4,329 writes and matching reads; 9/9 configurations passed. Directed simulation and Python Gray-pointer checks also passed. Yosys generic synthesis: 296 cells at default parameters, zero structural problems; memory replaced with registers (warning). No target RAM inference, metastability or timing certification.
