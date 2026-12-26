---
name: Marginal correction on a six-variable sum slice
does: Perturb a common marginal while retaining an exact sum and at least half of every uniform atom.
use_when: A linear conservation law obstructs independent reweighting and bounds must survive growing support.
kind: construction
field: Probability and mechanism design
status: proved
checked: CHECKED by Codex for the nullspace, compactness step and marginal identity, with a separate cube test
source: https://hexagonmath.org/2612.08358v1 · Auxiliary items section, subsection on balancing six offsets
found: 2026-12-26
---

## Statement

PROVED. Let $b\to\infty$ be integral, $t\in\mathbb Z$, $|t|=o(b)$. Let $U_t$ be uniform on ordered six-tuples in $[-b,b]\cap\mathbb Z$ summing to t, with first marginal $\pi_t$. Any probability π there of mean $t/6$ and $\|\pi-\pi_0\|_\infty=o(1/b)$ is, for large b, the common marginal of an exchangeable law with density at least $1/2$ relative to $U_t$.

## Why it works

For $K h(j)=E[h(J_2)\mid J_1=j]$ solve $(I+5K)h=\pi/\pi_t-1$ orthogonally to $j-t/6$. The quadratic form is $E[(\sum h(J_i))^2]/6$. CHECKED. Exchanging one unit between j and k while the other four fill the sum shows that a null vector has constant first differences. The mean constraint removes exactly that line.

Counts of completions give $\pi_t\asymp b^{-1}$, $\|\pi_t-\pi_0\|_\infty=O(|t|/b^2)$ and adjacent differences of Kh of order $\|h\|_\infty/b$. A sup-normalized approximate null vector would converge along a rescaled subsequence since it is uniformly close to −5Kh. Riemann sums and full support force its continuous limit to sum to zero on every zero-sum tuple. Using two then three nonzero entries gives oddness then additivity. Orthogonality kills the linear limit. Thus $\|h\|_\infty=o(1)$. CHECKED. The density $1+\sum h(J_i)$ is eventually at least half and conditioning gives exactly the desired ratio.

## Limits

No finite threshold is supplied. A Hilbert norm inverse alone does not guarantee positivity. I did not check the complete auction reduction.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED. On a single product-constrained SU(2) cube, convolution gives a one-face class-function response with inverse norm at most one in L². The same holds on even U(1) probes. Failed on unrestricted pairs. On periodic even Wilson boxes a normalized gauge-invariant pair score requires any realizing density derivative to cost at least order $\beta/(1+\log\beta)^2$ in L². See the [cube test](../work/2026-12-26/b01/cube.md) for the proof, Lean scope and abelian controls. ARGUED. For a restricted proposal test its projection on this score first.
