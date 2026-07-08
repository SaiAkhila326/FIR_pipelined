# FIR Pipelined — Pipelined FIR Filter Architectures (Verilog)

Three pipelined Verilog implementations of a 100-tap FIR filter, each exploring a different architecture for improving throughput and maximum frequency.

## How it works

An FIR filter computes `y[n] = Σ h[k] · x[n-k]`. Pipelining breaks this computation into stages separated by registers, trading extra latency for higher clock frequency and throughput.

- `approach1_p.v` — **Basic pipelined structure.** Registers are added after every tap (both on the shifted input and the running accumulation), breaking the critical path into 100 single-tap stages. This achieved a significantly better **fmax**.
- `approach2_p.v` — **Symmetric FIR with pipelining.** Exploits coefficient symmetry (`h[k] = h[M-1-k]`) to pre-add mirrored input samples before multiplying, halving the number of multipliers needed.
- `approach3_p.v` — **Transposed FIR structure.** Uses a generate loop to build a transposed-form pipeline, accumulating partial sums stage by stage via a chain of registers.

All three read filter coefficients from a `hex_coeff.vh` file at elaboration time via `$readmemh`.

The number of registes, DSP blocks and f_max were analysed and compared with non-pipelined approach using **Intel Quartus Lite**.

## Files

| File | Description |
|---|---|
| `approach1_p.v` | Basic pipelined FIR (registers after every tap) |
| `approach2_p.v` | Symmetric FIR with pipelining (halved multiplier count) |
| `approach3_p.v` | Transposed FIR structure |
| `Report.pdf` | Write-up covering FIR theory, pipelining concepts, and timing analysis for each approach |
