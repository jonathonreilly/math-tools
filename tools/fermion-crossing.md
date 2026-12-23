---
name: Two-cut crossing by shared fermion variables
does: Split a crossing into two integer tensors with simultaneous rank and cancellation bounds.
use_when: Many parallel labels must cross but splitting each species separately would mix the cuts.
kind: construction
field: Tensor networks
status: proved
checked: Codex checked pole cancellation, intermediate energies and the nuclear norm obstruction by hand
source: https://hexagonmath.org/2612.05942v1 §§3–4, Lemma 3 and Appendix A
found: 2026-12-22
---

## Statement

PROVED. For integers $b,H\ge1$, let $D_b(E)$ count finite subsets of $\{1,\ldots,b\}\times\mathbb N_0$ with total cost $h=\sum(i+1/2)\le E$. If $1\le d<D_b(H)$, write $T_{ijkl}=\delta_{ik}\delta_{jl}=U+V$ on $d$ labels with integer entries. Over $\mathbb C$ one can achieve
$$
R=\max(\operatorname{rank}U_{ij|kl},\operatorname{rank}V_{il|jk})\le8H^3 D_b(2H),\qquad
K=(\|U\|_F+\|V\|_F)/d\le 2d\,2^{34H}D_b(H)D_b(2H).
$$

## Why it works

Use creation and signed deletion on exterior basis states, forming $\psi_a(z)=\sum_i(c_{ai}z^i+a_{ai}z^{-i-1})$. For a state $I$ normally order its product of divided derivatives of these fields, one of order $i$ per mode. For equally numerous nonempty $I,J$ of size $m$, multiply their graded commutator in variables $z,w$ by $(z-w)^L,\ L=h(I)+h(J)-1$. CHECKED. Every incomplete matching misses energy at least one. Its two Laurent expansions now coincide. Only the full contraction has a simple pole left. Its jump at coefficient $z^{-1}w^0$ gives identity on the external state times a signed determinant of $\delta_{ae}\binom{i+j}{i}$.

Insert a basis between the products. The two orders see energies $h(\beta)\pm(h(J)-r)$ for $0\le r\le L$, both at most $2H$ (external input $\beta$ costs at most $H$). Group by $m,h(J),r$ and intermediate state, one outer product per group per order. Invert the determinant blocks on the first wire via exterior powers of the triangular Pascal matrix and its transpose, then restrict labels. Lowering indices respects the cutoff. A single pair of variables keeps exactly two cuts.

## Limits

CHECKED. Each designated flattening of $T$ is unitary, so $d^2=\langle T,U+V\rangle\le\sqrt R\,dK$. Relative branch errors can cost a factor $K$. The source bounds entries before inversion by $2^{32H}D_b(2H)$, then pays $2^{2H}D_b(H)$. I did not replay the finite examples or optimize the large-deviation bound.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Failed as a uniform relative-error guarantee for a growing crossed boundary alphabet. Already $R=o(d^2)$ forces $K\to\infty$. Test any replacement on the bare swap before introducing Wilson weights.
- Tensor crossing problem (2026-12-22) · ARGUED. Open target in §5 is polynomial $K$ at $R=d^{\sqrt2+o(1)}$. Track actual inverse minors instead of absolute row sums.
