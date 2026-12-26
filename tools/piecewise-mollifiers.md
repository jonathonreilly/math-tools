---
name: Removing unequal mollifiers against one positive reference
does: Prove nonvanishing of a sum from separately normalized mean squares, then bound the mass of high vanishing orders.
use_when: Long pieces need shorter inverse approximations and a rare exceptional set can dominate the mean.
kind: concentration
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the probability and terminal tail budgets. Neither the Poisson comparison nor the twist distribution was independently proved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/paper.pdf (§6, counting and rank-weighted tails with §5 product event https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/build/sections/model.tex#L271-L343) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/build/sections/tail.tex#L12-L210
found: 2026-12-26
---

## Statement

**PROVED** The comparison step has the following sufficient hypotheses. On a probability space write \(S=S_0+\sum_{j=1}^J S_j+S_*\), \(J\ge1\), with real multipliers \(H_j\), positive \(P_j\) and \(A\ge a>0\). Assume for a positive integer \(k\) and fixed \(C\)
\[
 E|H_0S_0-A|^2\le C/k^2,\quad
 E|H_jS_j|^2\le C2^{-3jk/2}\ (1\le j\le J),\quad
 E|S_*|^2\le C2^{-3Jk/2}.
\]
Outside probability \(C/k^2\) require simultaneously \(1/2\le H_jP_j\le2\) including \(j=0\), \(P_j\le2^{jk/8}P_0\) and \(1\le2^{Jk/8}P_0\). Then for \(3\sum_{j\ge1}2^{-3jk/8}<a/4\),
\[
 \Pr(S=0)\le C(1+4/a^2)k^{-2}
 +2C\sum_{j\ge1}2^{-jk/2}.
\]

## Why it works

**CHECKED** Exclude main error at least \(a/2\), normalized later terms above \(2^{-jk/2}\) and terminal above \(2^{-Jk/2}\). Chebyshev and a union bound give the stated price without independence. The main term now has modulus at least \(aP_0/4\). All other terms together cost at most \(3P_0\sum 2^{-3jk/8}\). In the paper a completed derivative identity forces such a zero above rank \(k\) for one sign. Order \(k-1\) covers the other. Relative block truncation is proved on a full independent model. A separate comparison moves mean squares to integers before restricting to good products.

## Limits

For a nonnegative integer variable \(r\le M\) with \(\Pr(r>k)\le C'/k^2\) only for \(k_0\le k\le K\), summing indicators gives \(E[r1_{r>R}]\le C'(3/R+M/K^2)\) for integers \(k_0\le R<K,\ R\ge1\). The paper takes \(M=O(\log X)\) by Jensen and \(K=\lfloor(\log X)^{3/5}\rfloor\). A mass \(1/K^2\) at \(K^2\) shows why the extra terminal term matters. Density alone gives no weighted conclusion.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), test the terminal budget for spectral counts. A positive reference at a shorter time could pay for high energies. First check that its normalized trace is bounded independently of the mesh. An increasing degeneracy above the last tested energy defeats a truncated estimate.
- **ARGUED** Higher analytic-rank moments for quadratic twists, open. A \(k^{-2}\) tail does not even ensure uniform integrability of the second moment. One needs stronger decay and a longer effective range.
