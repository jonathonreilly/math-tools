---
name: Polynomial barrier for a signed history integral
does: Certify a weighted integral stays nonnegative although its instantaneous source can be negative.
use_when: A monotone scale variable bounds a second coordinate, and the uncontrolled derivative enters through a square.
kind: bound
field: Spin glasses and differential inequalities
status: proved
checked: Codex checked the completion of squares and the initial and final regimes. Lean 4.33.1 kernel checked the normalized polynomial on the larger interval up to 21/8 in work/Barrier.lean. No Parisi PDE replay.
source: https://hexagonmath.org/2612.05760v1 §5 Convexity on the gap and appendix Accumulation at the origin, accumulator lemma and certificate
found: 2026-12-22
---

## Statement

PROVED using a polynomial certificate. Let $\ell,k$ be real $C^1$ functions on $\mathbb R$ with $0\le k\le\ell$ and $\dot\ell=2\ell-k$. Define
$$Q=\tfrac12(\dot k-3k)^2+k^2(1-4\ell+k)+\ell^4.$$
Assume $\int_{-\infty}^0 |Q(t)|e^{-5t}dt<\infty$. Then at every $\tau$,
$$W(\tau)=\int_{-\infty}^\tau 2Q(t)\exp\left(\int_t^\tau(5-\ell(s))ds\right)dt\ge0.$$
For example the pointwise expression $Q$ is negative at $\ell=1,k=9/10,\dot k=27/10$.

## Why it works

Unless identically zero, $\ell$ increases with $\ell\le\dot\ell\le2\ell$. Below $1/4$ one has $Q\ge\ell^4$, so at the first crossing $W\ge2(1/4)^4/(8-19/4)=1/416$. Up through $3/8$ the possible negative cubic is bounded by $(8\ell-2)^3/54$ when $\ell\ge1/4$, at most $\ell^4$ since $(y+2)^4/y^3\ge81$ for $0<y=8\ell-2\le1$.

On the middle interval put $d=k/\ell$ and $Y=\ell^4 p(\ell,d)/1024$ with
$$p=222-25\ell+(617-343\ell)d+(368\ell-833)d^2.$$
Subtract $2Y$ from $W$. Completing the square in $\dot k$ leaves $(\dot k-3k-Y_k)^2$ and
$$B=2(5-\ell)Y-2(2\ell-k)Y_\ell-6kY_k-Y_k^2+2k^2(1-4\ell+k)+2\ell^4,$$
where partial derivatives treat $\ell,k$ as independent. The source certifies $B\ge0$ for $1/4\le\ell\le26181/10000$, $0\le d\le1$. CHECKED with Lean on $[1/4,21/8]\times[0,1]$ by writing $1024^2B/\ell^2$ as a positive sum of products of distances to box sides on six closed subrectangles. Thus $(W-2Y)'\ge(5-\ell)(W-2Y)$. The entry bound suffices since $\max_d p(1/4,d)/1024<4/13$. Also $p\ge0$ from $3/8$ to the upper endpoint by checking both endpoint quadratics in $d$ and interpolating in $\ell$. For $\ell\ge(3+\sqrt5)/2$ minimizing at $k=\ell$ gives $Q\ge\ell^2(\ell^2-3\ell+1)\ge0$. Restart the integral there.

## Limits

A positive accumulated reserve is required at entry. Dropping the derivative square, changing the growth rate, or removing the cone invalidates the certificate. In the source the coordinates arise from $x=e^\tau$, $\ell=xL$, $k=x(L-xL')$ for a nondecreasing concave slope $L$ with $L(0)=0$. The reduction from the full Parisi equation and its regularity inputs have not been audited here.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth testing on a **signed sum over scales**. Find an exact recursion in which a local counterterm has already canceled between the two boxes. Seek a bounded state correction whose increment pays a negative contribution by completing a square. First test any proposed variables for two transitions with identical endpoints, one allowing a forbidden loss. A closed adverse cycle defeats every telescoping correction on those variables. No Wilson recursion of this form is supplied.
- ARGUED — suited to support-gap questions for mixed spin-glass Parisi measures where pointwise curvature fails. Recompute the cone and drift before reusing the constants.
