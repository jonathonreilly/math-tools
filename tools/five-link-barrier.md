---
name: Two wells on five parallel Wilson links
does: Exhibits an exponentially small conditional heat-bath gap even though each interacting pair has only polynomial loss.
use_when: A relaxation argument needs every frozen environment to mix with a polynomial cost.
kind: counterexample
field: Lattice gauge theory
status: proved
checked: Codex derived the symmetric 4D construction, energy split and single-link sign test independently of the saddle analysis.
source: https://doi.org/10.5281/zenodo.25555952 Proposition 1, Theorems 2 and 5 for the asymmetric three-dimensional precursor
found: 2027-01-01
---

## Statement

CHECKED here. This is a separate symmetric endpoint of the paper's construction. On a 4D periodic SU(2) Wilson lattice with lengths at least six or on the integer lattice, there are held exteriors of five parallel live links, independent of $\beta\ge1$, for which unit-rate single-link conditional heat bath has gap at most
\[
 C\beta^{15/2}\exp(-3\beta/8192)
\]
with a universal finite $C$. The same exponential bound holds with a different $C$ for the round gradient form. No sign constraint on held plaquettes is imposed.

## Why it works

Use five links from height zero to one along the fourth axis. In the first two coordinates their bases are the origin and four nearest neighbors, all at third coordinate zero. Write their quaternions as $x,y_1,\ldots,y_4$. Take unit purely imaginary $v_j$ at the tetrahedral vertices $(\pm1,\pm1,\pm1)/\sqrt3$ with sign product positive. Set the joining links to identity. Each arm has three other neighbors in the first two coordinates. For each such edge oriented outward from the arm set its horizontal links at heights zero and one to $r_j=(1+v_j)/\sqrt2$ and $r_j^{-1}$, with the opposite vertical link identity. Distinct arms are nonadjacent. In direction three set horizontal links to identity and set each opposite vertical link to $+1$ on the positive side and $-1$ on the negative side. All these prescriptions are disjoint. Take all remaining links identity. The two extra staples cancel at every live link. Thus the conditional log weight divided by $\beta$, up to a constant, is
\[
 S=\sum_j (x+3v_j)\cdot y_j .
\]

Put $L_j=|x+3v_j|\ge2$, $Y_j=(x+3v_j)/L_j$. For $z\in[-1,1]$, $d^2\sqrt{10+6z}/dz^2\le-9/64$. Since $\sum v_j=0$ and $\sum v_jv_j^T=(4/3)I$ on imaginary coordinates,
\[
 4\sqrt{10}-S\ \ge\ (3/32)|\operatorname{Im}x|^2+\sum_j|y_j-Y_j|^2 .
\]
There are exactly two maximizers, with $x=\pm1$, $y_j=Y_j$. Set $T=\sum_j\operatorname{Re}y_j$. On $|T|\le1$ the deficit is at least $3/8192$. Indeed this follows immediately for $|\operatorname{Im}x|\ge1/16$. Otherwise $x$ is within $\sqrt2/16$ of a real pole. Normalizing $x+3v_j$ has derivative norm at most $1/2$ on the connecting segment. Thus $|\sum\operatorname{Re}Y_j|\ge4/\sqrt{10}-\sqrt2/8>1+1/16$, using $\sqrt{10}<19/6$ and $\sqrt2<3/2$. Cauchy then costs at least $1/1024$ in the sum of squares.

A ball of radius $\beta^{-1/2}$ about a maximum gives partition mass at least $c\beta^{-15/2}e^{4\beta\sqrt{10}}$ by Taylor's theorem in the fixed fifteen dimensions. Reflection of the real component alone is a symmetry of all five spins simultaneously. The sign of $T$ has mean zero and variance one. A center redraw cannot change it. An arm redraw moves $T$ by at most two, so a sign change has at least one endpoint in $|T|\le1$. Stationarity bounds the form by $16P(|T|\le1)$. For the gradient form smooth the sign inside this strip with bounded derivative, using concentration at the two maxima for the variance.

## Limits

The exterior was designed. Its occurrence at large $\beta$ in the periodic law has not been shown to obstruct relaxation. Releasing the other links opens new paths. The source treats a different asymmetric family and computes its saddle height for Langevin dynamics. Its strict positive-face result is not asserted for the extra staples here.

## Tried on

- Four-dimensional Wilson heat bath (2027-01-01), CHECKED. Every interacting pair in the example satisfies [the pair estimate](two-live-links.md). A polynomial uniform gap for all such frozen sets fails. The proof uses three imaginary directions. The circle already has the smaller opposite-field obstruction.
