---
name: Shellwise signing before a global Fourier transform
does: Flatten a localized orthonormal basis with a logarithmic cost set by each block and its nearby tests.
use_when: A global union bound loses the dimension but row norms decay by distance from block centers.
kind: construction
field: Complex geometry and harmonic analysis
status: proved
checked: CHECKED by Codex with an explicit test budget and a Fourier grid.
source: https://arxiv.org/pdf/2612.40884v1 §6.1 Lemma 6.1 and §6.2, pp. 32–37
found: 2026-12-26
---

## Statement

PROVED in the polynomial shell-growth setting. CHECKED here in a finite form. Take an ordered orthonormal basis of $N$ vectors in a complex Hilbert space and a finite family of linear tests $x$. Divide the list into consecutive blocks $B$ of lengths $k_B$. For each block separately partition the tests into shells indexed by $\ell\ge0$ of sizes $m_{B\ell}$. Write $\sigma_B(x)^2=\sum_{u\in B}|x(u)|^2$, $g_B=\lceil4\pi(k_B+1)^2\rceil$. There are signs on the basis such that every column $v$ after the normalized discrete Fourier transform of the signed list satisfies
\[
 |x(v)|\le {4\over\sqrt N}\sum_B \sigma_B(x)
 \sqrt{\log(16g_B m_{B\ell}(\ell+1)^2)},\qquad \ell=\ell_B(x)
\]
with the shell index evaluated inside the sum. The resulting columns still form an orthonormal basis.

## Why it works

CHECKED. Use independent signs inside one block. For fixed unit phase $z$, the signed sum of $z^b x(u_b)$, $0\le b<k_B$, exceeds $t\sigma_B$ in modulus with probability at most $4e^{-t^2/4}$ by real and imaginary tails. Use $t=2\sqrt{\log(16g_B m_{B\ell}(\ell+1)^2)}$ on a grid of $g_B$ phases. The total failure probability is at most $\sum_{\ell\ge0}1/[4(\ell+1)^2]<1$. Each polynomial coefficient is at most the circle maximum $M$, so the angular derivative is bounded by $k_B^2M/2$. The nearest grid point captures at least $7M/8$. Choose signs block by block. Starting a block later only adds a common phase. Thus all $N$ frequencies cost the same local logarithm.

## Limits

Blockwise triangle inequalities still cost the displayed sum. The paper maintains a local trace reserve on increasing balls while shrinking residual evaluations geometrically. I did not audit that geometric induction. Arbitrary dense blocks can pay the full logarithm.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, failed as a trace estimate. A unitary basis change leaves the sum of squared evaluations and transfer trace unchanged. This only helps a subsequent columnwise estimate whose gain survives resumming multiplicities.

- Uniform equidistribution of bounded holomorphic bases (2026-12-26, source p. 3), open in the paper. Add tests for compressed multiplication operators. They are quadratic in the signs, outside this lemma.
