---
name: Nested chain inference with a shared emission dictionary
does: Reuse segment partition functions across clusters while retaining all latent dependencies within a record.
use_when: Known segment boundaries separate repeated local states from cluster-dependent ordering of segment types.
kind: construction
field: Statistical inference
status: tested-only
checked: CHECKED by finite summation the conditional factorization and normalized marginal update. Did not reproduce fits, performance or convergence.
source: https://arxiv.org/pdf/2612.40024 §§2.1–2.2, (2.1) and (2.5)–(2.13), pp. 4–11
found: 2026-12-26
---

## Statement

CHECKED identity underlying the paper's tested statistical model. Assume finite labels and a record split into nonempty segments $n=1,\ldots,N$. For cluster $o$, type sequence $p_n$ and local states $s_{nt}$ let the nonnegative unnormalized mass be
$$w_o\prod_n A_o(p_{n-1},p_n)
 \left[\sigma_{p_n}(s_{n1})\prod_{t>1}B_{p_n}(s_{n,t-1},s_{nt})\prod_t \ell_{s_{nt}}(x_{nt})\right],$$
with start symbol $p_0$, finite factors and positive total mass. Emissions are shared, local chains restart each segment, and the type selects dynamics. Weights can be exponentials of expected log parameters, without row normalization.

Sum the bracket over local paths to obtain $Z_n(p)$ and retain its normalized state marginals $r_{nt}(s\mid p)$. Sum $\prod_n A_o(p_{n-1},p_n)Z_n(p_n)$ over type paths for $Z(o)$ and retain type marginals $\rho_n(p\mid o)$. Then
$$P(o)=w_oZ(o)/\sum_h w_hZ(h),\quad
P(s_{nt}=s)=\sum_{o,p}P(o)\rho_n(p\mid o)r_{nt}(s\mid p).$$
Omit zero-weight branches. Pool these last weights for shared emission updates. Use adjacent-state marginals in the same way for transition counts.

## Why it works

CHECKED. Conditional on the type path, sums over segment paths separate. An inner forward–backward pass per segment and type therefore suffices for **all** clusters. Its normalizer is the emission for the outer pass. Dividing individual transition rows by their sums prematurely would reweight paths. The paper uses finite truncations in a variational fit and projects functional observations to finitely many coordinates.

## Limits

The identity is exact for the displayed factors. Quality of the variational approximation and the inferred groups is empirical. Carrying a hidden endpoint across segments would require matrix-valued messages. For Gaussian shifts of a common reference measure the likelihood also needs Cameron–Martin admissibility.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A scalar segment summary would require a restart across a cut. Fix two different boundary holonomies and compare their outgoing weights. Dependence on the incoming holonomy kills that simplification, leaving a transfer kernel of growing dimension.
