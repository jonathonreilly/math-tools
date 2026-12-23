---
name: Simultaneous rectangle counts in a partially exposed permutation
does: Control every rectangular sum in an incidence table even when the rectangle is chosen after adaptive exposure.
use_when: A random matching is explored from either side and each revealed pair contributes a bounded-degree matrix.
kind: concentration
field: Combinatorial probability
status: proved
checked: Codex checked the conditional means, dilation and tail exponent. The matrix formulation isolates the hypotheses used in the proof.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000106-single-key-alternating-cipher/single-key-alternating-cipher.pdf §8.2, Theorem 8.5 and preceding matrix inequality, pp. 16–17
found: 2026-12-22
---

## Statement

**PROVED** (matrix argument of Theorem 8.5). For $u,v\in[N]$ let $A_{uv}$ be fixed nonnegative $N\times N$ matrices with row and column sums at most $\mu>0$. Assume entrywise $\sum_v A_{uv}\le\mu$ for fixed $u$ and $\sum_u A_{uv}\le\mu$ for fixed $v$, where the scalar bounds every entry. Expose $1\le q\le N/4$ fresh pairs of a uniform permutation, each time specifying one unused endpoint on either side as a function of past observations and independent coins. Let $S$ be the sum of their matrices.

**CHECKED**. For any $s>0$, with probability at least $1-2N e^{-2s}$, simultaneously for all subsets $V,U\subseteq[N]$,
$$
 1_V^TS1_U\le\mu\left(\frac{4q|V||U|}{3N}
                +4\sqrt{s q|V||U|}\right).
$$
The source takes an incidence matrix indexed by two families of permutations $f_k,g_k$, counting the indices with $f_k(a)=u,\ g_k(v)=b$ in cell $(a,b)$. It suffices that the multiplicity of any prescribed input-output pair in either family is at most $\mu$.

## Why it works

**CHECKED**. Given the history the unspecified endpoint is uniform on at least $3N/4$ sites. Thus the conditional mean is bounded entrywise by $4\mu/(3N)$. Each increment has operator norm at most $\mu$ by row and column sums, hence centered norm at most $2\mu$. For centered increments $X$, dilate to the symmetric block matrix with off-diagonal blocks $X,X^T$. Convex interpolation of the exponential between the spectral endpoints bounds its conditional moment by $e^{2\lambda^2\mu^2}I$. **CITED** Golden–Thompson and iteration give tail $2N e^{-z^2/(8q\mu^2)}$. Take $z=4\mu\sqrt{sq}$ and test on indicator vectors. Only the one matrix event has to hold.

## Limits

Conditioning on either endpoint makes both entrywise hypotheses necessary for this proof. Repeatedly revealing an already known pair breaks the fresh mean calculation. For tiny rectangles the square-root term can dominate the trivial bound.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct use. Replica pairings under interacting boundary weights do not give uniform matching completions. Check the conditional law of the second match before attempting any concentration step.
- Random Latin square discrepancy (2026-12-22) — **ARGUED**, untested for a single matching layer. A second layer conditioned on the first requires a new bound on remaining completion probabilities.
