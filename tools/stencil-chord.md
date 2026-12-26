---
name: Certifying an analytic chord by sixteen samples
does: Encloses values between mesh nodes using second differences and a coarse holomorphic bound that enters only at order sixteen.
use_when: Direct second-derivative enclosures lose a small strict margin in a scalar inequality.
kind: computation-to-proof
field: Validated interpolation
status: proved
checked: Codex checked the Newton recurrence and midpoint bound by hand. The Lean kernel verified the two rational constants in work/Checks.lean.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mahler-Conjecture-for-General-Convex-Bodies-September-22-2026/paper.pdf Appendix A, interpolation from second differences
found: 2026-12-26
---

## Statement

**CHECKED** rescaling of the **PROVED** interpolation lemma. For $h>0$ sample a real function at $x+kh$, $-7\le k\le8$. Suppose it extends holomorphically and is bounded by $B$ on disks of radius $R>0$ around every real point of the stencil interval. Let $M$ bound the absolute **unscaled** second differences of the samples, and $L$ be the affine interpolant at $x,x+h$. Throughout that central cell,
\[
 |\Psi-L|\le \frac{4387}{8192}M+B(h/R)^{16}\prod_{j=0}^{7}(j+1/2)^2 .
\]
For $B=400000,\ h=1/40,\ R=.36$, the last term is $<10^{-5}$.

## Why it works

Compare nested interpolants on nodes $1-l,\ldots,l$ after rescaling to mesh one. At $\theta\in[0,1]$ blend the polynomials omitting the last and first nodes with weights $(l-\theta)/(2l-1)$ and $(\theta+l-1)/(2l-1)$. Relative to the previous interpolant each adds a Newton term of order $2l-2$. Its difference is bounded by $2^{2l-4}M$. Paired factors have absolute value $(j+1/2)^2-(\theta-1/2)^2$. Thus the seven increments cost
\[
 M\sum_{l=2}^8\frac{2^{2l-4}}{(2l-2)!}\prod_{j=0}^{l-2}(j+1/2)^2 .
\]
For the remainder use the real interpolation error and Cauchy's estimate on the disks. This proves the bound without trusting derivatives estimated by finite differences.

## Limits

The real-valued hypothesis gives a real interpolation remainder. Bound the whole analytic neighbourhood, including beyond both ends of the central cell, and certify node errors when computing differences. The paper also needs special-function enclosures, segment and tail certificates. Those were not replayed here.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** For a fixed scalar Wilson comparison function try to enclose a strict margin between certified coupling samples. First prove a complex disk free of zeros for any logged ratio, with uniform $R/h$ and $B$. A disk shrinking with lattice volume or uncontrolled second differences defeat the test. This validates a proposed inequality only after the selective input has been found.

