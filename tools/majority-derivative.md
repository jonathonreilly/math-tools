---
name: A strict majority selector by differentiating a degree constraint
does: Read a projected majority symbol while leaving a residual tensor independent of the projection.
use_when: Many sites carry large labels but a public query needs only a few bits of the winner.
kind: algebraic
field: Extremal combinatorics
status: proved
checked: Codex checked the monomial reduction, local derivative and all threshold cases by inequalities.
source: "[One-wire vote lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-exponential-bound-for-sunflowers-November-24-2026/build/vote.tex#L41-L151) · [Application to bounded costs](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-exponential-bound-for-sunflowers-November-24-2026/build/recurrence.tex#L1-L39)"
found: 2026-12-26
---

## Statement

PROVED. Take an algebraically closed field of positive characteristic $p$, a nonempty finite voter set $C$, $n\ge1$ active voters, finite alphabet $A$ and any projection $\pi:A\to B$. Let $W_s$ have coefficient one on nonnegative local degree tuples of total $s-1$, zero otherwise. Choose a power $m$ of $p$ at least $100(n+1)^2$, $a=\lfloor n/2\rfloor+1$, $d=\lfloor(m-1)/a\rfloor+1$. A polynomial specialization and local degree shifts produce, if symbol $y$ has count $t_y\ge a$,
$$ e_{\pi(y)}\otimes W_{2(m-1)-dt_y+1}\otimes\bigotimes_{x\ne y} W_{m-dt_x}, $$
with residual slots indexed by symbols, independent of $\pi$. On unanimity this residual is fixed up to a slot permutation.

## Why it works

CHECKED. In each slot use degrees $0,\ldots,2m$ per voter. Define $V(z)$ by taking the coefficient of $T^{m-1}$ in $T^{\sum e_i}$ modulo $T^m-zT$. Nonzero entries have total $k(m-1)$, $k\ge1$, and equal $z^{k-1}$. Thus $V(0)=W_m$ and $V'(0)=W_{2m-1}$. Sum over the choice $x$ of a single differentiated slot, attaching $e_{\pi(x)}$. At $z\ne0$ the derivative multiplier $(\sum e_i/(m-1)-1)/z$ splits into local operators, each requiring only the projected label at the output. The $m$ distinct roots give a rank-$m$ evaluation representation of $V(z)$.

Specialize to zero. Each active voter lowers the degree in its own slot by $d$, killing underflow. Only the winning slot needs differentiation since $(a-1)d\le m-1<ad$ and $nd\le2(m-1)$ by $2a-n\ge1$ and the bound on $m$. Every surviving degree tuple lifts uniquely.

## Limits

No promise for ties. One slot per symbol can be expensive. The paper recovers most of this price on unanimous words using its fixed-degree tensor estimate and uses two votes inside a recursive mask construction. I did not verify all the geometric costs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A majority of plaquette labels is not an exact restriction on the other labels, and the operation preserves no positive real norm.
- Sharp sunflower bounds as the petal count grows (2026-12-26) · ARGUED, open. Count the net cost after cancellation on unanimous columns, including tie handling.
