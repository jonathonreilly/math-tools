---
name: Pairing restriction histories before the last cut
does: Control exceptional pairs on stopped intersections using only large-set mass estimates and one final worst-case bound.
use_when: Repeating a bounded but noncontractive restriction kernel would raise a bad constant to the depth.
kind: counting
field: Incidence geometry
status: proved
checked: Codex derived the finite-threshold inequality by integrating two histories.
source: Hexagon 2612.05905v1 [§10.2, Lemma 10.4 and (10.5), pp. 28–29](https://hexagonmath.org/pdf/2612.05905v1#page=28)
found: 2026-12-22
---

## Statement

PROVED there at power thresholds. CHECKED finite form. Let $Q$ have $n$ points, $\pi$ uniform on ordered distinct pairs, $p(U)=|U|(|U|-1)/(n(n-1))$. Let $\sigma$ be a finite nonnegative measure on subsets $C$. Use product measure on successive choices, $U_0=Q$, $U_j=U_{j-1}\cap C_j$. Fix integers $2\le l\le m<n$, $d\ge1$, $A\ge1$. Assume
$$\int p(U\cap C)d\sigma\le A p(U)\quad(|U|\ge l),\qquad
\sup_{x\ne y}\int 1_{\{x,y\}\subset C}\,d\sigma\le K.$$
Stop at $|U_j|\le m$ or $j=d$, whichever comes first. Integrate paths of each stopped length against the product measure of that length. For any exceptional pair set $L$ the integral of $\pi(L\cap U_\tau^2)$ is bounded by
$$K\sqrt{\pi(L)}\sqrt{1+\frac{l(l-1)n(n-1)}{m^2(m-1)^2}}\sum_{j=0}^{d-1} A^j.$$

## Why it works

CHECKED. Let $W_j(x,y)$ integrate survival of the pair through $j$ cuts with $|U_j|>m$. Active paths have total unweighted mass at most $A^j n(n-1)/(m(m-1))$, by iterating the large-set estimate. Expand $\mathbb E_\pi W_j^2$ over two paths. Intersections of size below $l$ cost at most their maximal pair mass times the squared path-mass bound. For larger intersections concatenate both lists. Every prefix contains the intersection, so $2j$ applications cost at most $A^{2j}$. For each stopping length drop the stop restriction at the last cut, pay $K$ once and use Cauchy–Schwarz on $1_LW_j$.

## Limits

The threshold ratio matters. Take $m$ substantially above $\sqrt{l\,n}$ to make the correction small. The paper's geometric work producing the restrictions uses two coordinates, bisectors, thinning and a once-only split of shells. I did not check its number-field estimates.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, untested for exceptional pairs of defects in repeated spatial restrictions. First require a common nonnegative measure and the same pair bound on intersections of two histories. Check $A^d$ and $dK\sqrt{\pi(L)}$ at physical depth. A fixed excess in $A$ or persistent exceptional mass defeats uniform control. No Wilson measure with these properties established.
- **Erdős pinned distances (2026-12-22)** The paper uses this step toward a polylogarithmic loss. It does not give the conjectured sharp logarithmic power.
