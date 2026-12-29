---
name: Bounding marginal attribution by a decision path
does: Give a sharp depth-only bound on the Shapley contribution of a feature absent from all minimal certificates.
use_when: A path can make a bit immaterial before it has fixed the output class.
kind: bound
field: Boolean functions
status: proved
checked: CHECKED by Codex using paired completions and direct evaluation of the extremizer
source: https://arxiv.org/pdf/2612.40833 Theorem 11 and App. A.6, Lemma A.2
found: 2026-12-26
---

## Statement

PROVED. Let $g:\{0,1\}^n\to\{-1,1\}$ be computed by a deterministic binary decision tree of depth $d\ge1$. At $x$, suppose no inclusion-minimal set of bits whose values at $x$ force $g(x)$ contains $i$. Let $\nu(S)$ be the uniform conditional mean fixing $S$ to $x$. In a uniform permutation let $S$ precede $i$. Then
$$\left|\mathbb E[\nu(S\cup\{i\})-\nu(S)]\right|\le1-\frac{2(1-2^{-d})}{d}.$$
Equality is possible for every $n\ge d\ge2$.

## Why it works

CHECKED. Extract a minimal certificate from the observed path. If its size is below $d$, fixing it makes paired completions differing only at $i$ agree. If size $d$, the path tests $d$ distinct other bits. Its first $d-1$ tests already force paired completions to agree because the last test cannot read $i$. Thus for some $a\le d-1$ fixed shielding bits, the marginal is bounded by $1-2^{-(a-s)}$ if $s$ precede $i$. Their relative order gives uniform $s=0,\ldots,a$. The mean increases with $a$. At the zero input use output $+1$ precisely if bit one is set or bits two through $d$ are all zero. Bit one is irrelevant to the unique minimal certificate, and all its marginals attain the bound with common sign.

## Limits

ARGUED. Uniform independent completion and sign coding are used. Zero-one outputs halve the bound. I did not check the ensemble extensions.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. Fixing local Wilson data rarely makes paired completions have identical global responses.
