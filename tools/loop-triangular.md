---
name: Triangular mode pairing at level zero
does: Produce linearly many independent vectors of the same weight from one positive-mode invariant.
use_when: A central term has vanished, so oscillator counting no longer detects multiplicity.
kind: algebraic
field: Affine Lie algebras
status: proved
checked: Reader recomputed the commutators including the zero diagonal test
source: https://arxiv.org/pdf/2612.40827 §3.5 Lemmas 3.11–3.12, equation (3.6), p. 12
found: 2026-12-26
---

## Statement

PROVED. On a complex weight module for $\mathfrak{sl}_2[t,t^{-1}]\rtimes\mathbb CD$ at level zero use $x_j=x\otimes t^j$, $[D,x_j]=jx_j$, $[e,f]=h$, $[h,e]=2e$. Suppose a weight vector $v$ is killed by all strictly positive modes and $h_0v\ne0$. Exchange $e,f$ and negate $h$ if needed so $e_0 f_0 v\ne0$. For each $n\ge2$ the $n-1$ vectors $e_{-\ell}h_{\ell-n}v$, $1\le\ell<n$, are independent at the weight of $v$ shifted by the root of $e$ and degree $-n$.

## Why it works

CHECKED. Test column $\ell$ by $h_k f_{n-k}$, $1\le k<n$. Commuting $f$ first produces $-h_{n-k-\ell}h_{\ell-n}v+2e_{-\ell}f_{\ell-k}v$. The first term dies under $h_k$ since Cartan modes commute. The second becomes $4e_{k-\ell} f_{\ell-k}v-4e_{-\ell}f_\ell v$. The last term vanishes. For $k<\ell$ the surviving rightmost mode kills $v$, and the diagonal gives the same nonzero vector $4e_0 f_0 v$. Successive rows force all coefficients to vanish.

## Limits

Nonzero central level changes the Cartan commutator. A zero horizontal weight does not by itself give the pivot. I did not check the general reduction furnishing the invariant.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Even a formal family of loop modes needs a common physical energy and gauge-invariant creation operators to certify a trace obstruction.
