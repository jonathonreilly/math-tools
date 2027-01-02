---
name: Derivative surgery along a matrix path
does: Replace one linear germ by another with simultaneous control of singular values and volume distortion.
use_when: A large local change of derivative must preserve strict inequalities throughout a gluing region.
kind: construction
field: Smooth dynamics
status: proved
checked: CHECKED by hand the rank-one derivative error and the polar interpolation without commutativity.
source: https://arxiv.org/pdf/2612.36689v1 §4 pp. 13–15 Lemmas 4.1–4.2 and Proposition 4.3
found: 2026-12-29
---

## Statement

PROVED. Let $A,B\in GL_d(\mathbb R)$ have the same determinant sign. For $r,\epsilon>0$ there is a smooth diffeomorphism of $\mathbb R^d$ equal to $Ax$ for $|x|\ge r$ and to $Bx$ for $|x|\le\delta$ for some $0<\delta<r$. Everywhere the largest singular value of its derivative is at most the larger endpoint maximum plus $\epsilon$, the least at least the smaller endpoint minimum minus $\epsilon$, and its absolute Jacobian lies within $\epsilon$ of the interval between endpoint magnitudes. More generally the derivative can follow any prescribed smooth path from $B$ to $A$ to uniform error $\epsilon$ (then use path extrema).

## Why it works

PROVED. In polar coordinates on matrices join the orthogonal factors smoothly in one component. Multiply by $\exp((1-t)\log |B|+t\log|A|)$, where $|A|=(A^TA)^{1/2}$. CHECKED. Rayleigh bounds on the exponent suffice and its trace gives geometric interpolation of determinants, even when the two positive factors do not commute.

For path $P_t$ take a smooth monotone step $\rho$ flat outside $[0,1]$ from 0 to 1. Set $t=\rho(\log(|x|/\delta)/\log(r/\delta))$, $F(x)=P_t x$, $F(0)=0$. The rank-one error $(P'_t x)\otimes\nabla t$ has norm at most $\sup\|P'\|\sup|\rho'|/\log(r/\delta)$. Choose this smaller than the minimum conorm and the tolerances for derivative and determinant. Properness and the covering theorem give a global inverse.

## Limits

CHECKED. The core can be exponentially small. The Jacobian is only approximately preserved. Cone constraints need slack along the path itself. No check of the global manifold construction.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. A per-link log-Jacobian error bounded only by a fixed tolerance can add up over order $D^4$ links. Test cancellation of that sum before considering local changes of variables.
