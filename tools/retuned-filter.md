---
name: Retuning a squared Jackson filter
does: Approximates an interval by a reciprocal polynomial transmission with one exact integral constraint and quadratic weighted loss.
use_when: A dual weight vanishes at both switching points but the conserved weight is nonzero at one.
kind: bound
field: Scattering theory and approximation
status: proved
checked: CHECKED the endpoint bracket, weighted error and reversal identities by hand.
source: https://hexagonmath.org/2612.05739v1 §§2–4 and 6, symmetric amplitude construction
found: 2026-12-22
---

## Statement

PROVED in the reservoir setting, CHECKED abstraction. On the circle fix an arc $I=[a,b]$ of length strictly between zero and $2\pi$, a real bounded weight $B$ continuous near $b$ with $B(b)>0$, and a Lipschitz $G$ vanishing at both ends. For all sufficiently large integers $m$ there is a real trigonometric $q$ of degree $d\le2(m-1)$, $0\le q\le1$, with
$$\int Bq^2=\int_I B,\qquad \int |G||q^2-1_I|\le C m^{-2}.$$
Moreover $q^2$ is the squared off-diagonal modulus of a symmetric polynomial matrix unitary on the circle of degree at most $4(m-1)$.

## Why it works

CHECKED. Normalize $(\sin(mu/2)/\sin(u/2))^4$ to a probability kernel. Its normalizer has order $m^3$ by splitting at $1/m$, and its second moment is $O(m^{-2})$ by the same split. Convolve the arc ending at $v$ to obtain $q_v$. Squaring costs a factor at most two in pointwise error against a binary target. The unweighted integral error is $O(m^{-1})$ by the first moment. Hence $b\pm A/m$ bracket the exact constraint for fixed large $A$. Use continuity. Translations by $u$ change membership only within $|u|+A/m$ of the endpoints, so Lipschitz vanishing gives the square of that radius after integration. Average over $u$.

CITED Fejér–Riesz gives $|r|^2=1-q^2$. Put $p=z^dq$, $r^\#=z^{2d}\bar r$ on the circle. The symmetric matrix with diagonal $(r,-r^\#)$ and off-diagonal $p$ is polynomial and unitary since $p=z^{2d}\bar p$.

## Limits

PROVED in §2. A simple zero of the cost and slope cap $L$ force order $L^{-2}$ loss by testing the wrong side of a jump over length $1/(4L)$. Constants depend on the endpoint derivative of the constraint integral. I did not verify the Hamiltonian realization.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. Try smoothing a spectral cutoff only after proving a uniform weighted endpoint bound. A spectral atom at the moving boundary defeats this argument for traces. Positivity alone also works for U(1).
