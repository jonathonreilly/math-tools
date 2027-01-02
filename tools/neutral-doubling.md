---
name: Split a small doubling defect into charge and neutral purity
does: Replaces a trace at double time by its invariant part with an explicit quadratic error, while keeping the original trace at single time.
use_when: Symmetry sectors are accessible through twists and only the invariant sector can plausibly be controlled in detail.
kind: comparison
field: Spectral theory
status: claimed
checked: CHECKED by Codex — trace split, sector estimates and extremal example by hand, quadratic remainder and four weights in Lean 4.36.0
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf Appendix B motivates testing what a reflected bound can see. This separate reduction was derived here from the twist test in twisted-flux-slices.
found: 2026-12-26
---

## Statement

ARGUED here. Let $T$ be a nonzero positive compact operator with $T^n$ trace class for an integer $n>0$. Let $Q$ be an orthogonal projection commuting with $T$ whose range contains a top eigenvector. Write $Z_k=\operatorname{Tr}T^k$, $N_k=\operatorname{Tr}(QT^k)$. Set
$$
d=\log\frac{Z_n^2}{Z_{2n}},\qquad
s=2\log\frac{Z_n}{N_n}+\log\frac{N_n^2}{N_{2n}}.
$$
Both summands of $s$ are nonnegative. Always $d\le s\le2d$. If $d\le1/100$, then
$$0\le s-d\le d^2/3.$$
For a symmetry group the first term measures total charge outside the invariant sector. The second is the doubling defect computed entirely inside it. There is no multiplicity factor.

## Why it works

CHECKED. Normalize the eigenvalues of $T^n$ by $Z_n$, keeping multiplicities and resolving $Q$. They sum to 1. Write $p$ for the largest, $z$ for the sum of their squares and $a$ for the sum of squares in $Q$. Then $s=-\log a$, $d=-\log z$, and $z^2\le p^2\le a\le z$ since $z\le p$. This proves the global comparison.

The remaining eigenvalues after reserving one top vector have mass $1-p$. Squaring their sum gives $z\le p^2+(1-p)^2$. For $d\le1/100$ we have $p\ge z\ge1-d\ge99/100$, so
$$2p(1-p)\le1-z\le d,\qquad
s-d=\log(1+(z-a)/a)\le\frac{(1-p)^2}{p^2}\le \frac{d^2}{4p^4}\le d^2/3.$$
[Sectors.lean](../work/2026-12-23/b01/Sectors.lean) checks $3(z-a)\le d^2 a$ given the elementary bounds, and the weighted square estimate below. With two normalized eigenvalues $1-u,u$ and just the first retained, $s-d=\log(1+u^2/(1-u)^2)$ while $d=2u+O(u^2)$. Thus the small-defect order is sharp and the limiting coefficient can reach $1/4$.

## Limits

The invariant sector must contain a top eigenvector. If the only top eigenvector is discarded, even $s\le2d$ can fail. The quadratic error requires a small defect. For a sufficient test **use $s$ directly**. The small-defect result assesses how much that choice can cost near success. A neutral-sector bound alone leaves the first summand uncontrolled. This comparison supplies neither summand.

## Tried on

- **Yang–Mills (2026-12-26) · CHECKED reduction, ARGUED estimates open.** In each of the four successive rectangular doublings of a periodic SU(2) Wilson cube of side $D\ge3$, take the axis being doubled as time with $n=D$, same $\beta>0$ throughout and Haar probability. Take $Q$ to average the eight products of the three spatial center flips. Each flips links crossing a fixed transverse cut. These commuting involutions preserve the unmarked transfer. An invariant top vector exists by averaging a nonnegative maximizing eigenfunction. Gluing with a flip inserts a twist as in [twisted-flux-slices](twisted-flux-slices.md). Hence $N_k/Z_k$ is the mean of eight twist ratios, including the identity.
- **CHECKED.** Write $\Phi=\sum_i w_i d_i=16\log Z(D)-\log Z(2D)$ with $w=(8,4,2,1)$ and $\Psi=\sum_i w_i s_i$. If $\Psi\le1/100$ the original box passes. Conversely if $\Phi\le1/100$, each $d_i\le1/100$ and
$$\Phi\le\Psi\le\Phi+\tfrac13\sum_i w_i d_i^2\le\Phi+\Phi^2/3\le301/30000.$$
Thus the split loses at most $1/30000$ on a passing box. This uses the full periods $D$ and $2D$ of each rectangle, distinct from the short neutral trace in the lane's S1c. First test the charge term alone. A single twist below $399/400$ in the first orientation already rules out the original box. Passing every twist test still permits two equally weighted invariant states, with defect $\log 2$. The second test must see such a pair.
- **Symmetric spin systems · ARGUED.** Before estimating an even-sector gap alone, test whether both symmetry types carry comparable heat-trace mass. A nearly degenerate even–odd pair invalidates the omission of the charge term.
