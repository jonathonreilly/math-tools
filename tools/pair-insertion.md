---
name: Localized particle transfer between two exterior powers
does: Bound a localized exchange of k particles by the kth power of the observed fraction times two Hilbert–Schmidt norms.
use_when: The seam modes spread over many sites and transfer through each surrounding slab is summable.
kind: bound
field: Double dimers
status: proved
checked: CHECKED by Codex via a Gram determinant and Hilbert–Schmidt estimate at arbitrary degree. No check of the cap normalization or localization coupling.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-curve-scaling-limit-of-half-plane-double-dimers-September-23-2026/paper.pdf §2, spectrum and §3, sandwiched insertion (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-curve-scaling-limit-of-half-plane-double-dimers-September-23-2026/build/sections/30-short-segment.tex#L96-L218)
found: 2026-12-28
---

## Statement

PROVED for $k=2$ with absolute sums of transfer weights. CHECKED strengthening. On two copies of the real exterior algebra of $\mathbb R^n$ let $a_J^*$ denote left wedge multiplication by the increasing site wedge on $J$ and $a_J$ its adjoint. For $1\le k\le n$ set
$$O_S=\sum_{J\subseteq S,\ |J|=k}a_J\otimes a_J^*.$$
Let $Q$ be orthogonal with $|Q_{ij}|\le C/\sqrt n$. Assume the outgoing left and incoming right singular vectors **at the shared seam** of two transfers $T_-,T_+$ are occupation wedges in the common mode basis $Q$, tensorized across replicas. Restrictions to fixed particle sectors are allowed. With $\|\cdot\|_2$ denoting Hilbert–Schmidt norm,
$$\|T_+O_ST_-\|_{\rm op}\le (C^2 |S|/n)^k\,\|T_+\|_2\|T_-\|_2.$$

## Why it works

CHECKED. Nonzero occupation matrix entries uniquely determine the deleted and inserted mode sets $R,T$. Their coefficient up to sign is the minor $\det(Q^t1_SQ)_{R,T}$ by Cauchy–Binet. This is an inner product of two wedges of restricted columns. Each column has norm at most $C\sqrt{|S|/n}$, giving the displayed power without a factorial. Square the entries after multiplication by the two diagonal singular weights and sum. The double sum separates. For $|S|<k$ all minors vanish.

PROVED application. For transverse size $n=2p+1$ the normalized one-copy weights through $t$ columns sum to $2\prod_{j=1}^p(1+e^{-tu_j})^2$, where $u_j=\operatorname{arsinh}\cos(\pi j/(n+1))\gtrsim(p+1-j)/n$. The factor two accounts for the zero mode. Width $t\ge\eta n$ gives a uniform bound, also after taking two copies. A partition into order $1/h$ intervals of relative length $h$ now costs order $h$ for a pair.

## Limits

The signed transfer still needs a positive detector for an event. Delocalized one-body vectors do not guarantee delocalized many-body matrix elements without the wedge structure. The estimate is for the product, with normalization included in $T_\pm$.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · failed as a direct transfer. Test whether two marked plaquettes have matrix coefficients given by a single minor in compatible sector bases. General Wilson cut states have no such free-particle description. Also a uniform bound for a normalized transfer trace can itself contain the missing estimate.
- Interacting planar dimers (2026-12-28) · ARGUED · untested for loop scaling limits. First check if a perturbative remainder retains a power strictly greater than one in interval length.
