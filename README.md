<div align="center">

<h1>ipaccel</h1>

<a href="https://github.com/OpenXiRang/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v2.0.0-4C6A92?style=flat-square"></a>
<img alt="layer" src="https://img.shields.io/badge/layer-L4-2E3440?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>Compute · Encode · Accelerate — Compute and signal-processing accelerators. (10 packages).</sub>

</div>

<hr>

<h3>Packages</h3>

<div align="center">
<table>
<tr><th align="center" valign="middle"><small><small>Package</small></small></th><th align="center" valign="middle"><small><small>Maturity</small></small></th><th align="center" valign="middle"><small><small>Summary</small></small></th></tr>
<tr><td align="center" valign="middle"><small><small><code>cordic</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>Iterative shift-add CORDIC trigonometric, hyperbolic, and vectoring arithmetic accelerator.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>crc</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>CRC engine programmed at run time with width, polynomial, seed, reflection, final XOR, 32-bit word feed, and StreamSnk input.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>cvfpu</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>OpenHW CVFPU-inspired IEEE-754 single and half-precision arithmetic unit in Bluespec Haskell.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>fec</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>Systematic GF(2^8) Reed-Solomon parity encoder, syndrome checker, and single-symbol error corrector.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>fft</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>Radix-2 complex Q1.15 FFT and optional IFFT processor with programmable transform points.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>fir</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>Multi-tap reloadable signed FIR filter with optional Direct-Form-I biquad IIR feedback stage.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>gzip</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>Decompresses one gzip member fed byte by byte over the register interface, with DEFLATE stored, fixed and dynamic blocks and CRC-32 and size checks.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>hwpe</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>3D strided address generator and fixed-point MAC engine in BSV and BH wrapped onto PULP OBI.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>npu</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>Parameterized dim x dim INT8-to-INT32 MAC array accelerator with multi-tile accumulation, hardware ReLU and right-shift quantization.</small></small></td></tr>
<tr><td align="center" valign="middle"><small><small><code>rocc</code></small></small></td><td align="center" valign="middle"><small><small><code>simulated</code></small></small></td><td align="center" valign="middle"><small><small>Chipyard RoCC custom0/custom1 instruction decoder and accumulator engine in BSV and BH.</small></small></td></tr>
</table>
</div>

<h3>Verify</h3>

```console
$ xirang lint <package>
$ xirang test <package>
```

<hr>

<h3>License</h3>

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
