---
name: Triangular lattice recognition from three distances
does: Turns arithmetic shell constraints into local lattice inclusion and a positive cost for a missing site.
use_when: A sharp energy inequality localizes distances to a superset of lattice shells and leaves vacancy defects unresolved.
kind: rigidity
field: Crystallization
status: proved
checked: CHECKED by Codex by the norm congruence, the compactness argument and the sign of the vacancy cost.
source: https://doi.org/10.5281/zenodo.25652216 §8.2, Lemmas 8.3–8.5 and §9.2, Lemma 9.4, pp. 53–54, 58–59
found: 2026-12-26
---

## Statement

**PROVED.** Suppose all distinct pair distances of a planar set are $a\sqrt q$ with $a>0$, $q$ a positive integer. Given an equilateral triangle of side $a$, the set lies in the triangular lattice it generates. Such a triangle is forced if a point has four neighbours at $a$ and their mutual squared distances omit $2a^2$.

For fixed $a,R,\eta>0$ and size bound $M$, there exists $\delta>0$ with the following property. A set of at most $M$ points including the origin in the radius-$R$ ball about it, containing a triangle there with sides within $\delta$ of $a$, and every distinct pair distance within $\delta$ of the positive shells, admits an injective matching within $\eta$ to a rotated or reflected lattice through zero, fixing zero.

## Why it works

**CHECKED.** Without a unit pair among the four, their radius vectors have mutual inner products at most $-a^2/2$, making the squared norm of their sum negative. Normalize the triangle to $0,e,f$ with unit edges and $e\cdot f=1/2$. For $w=\alpha e+\beta f$, subtract squared distances to get $2\alpha+\beta,\alpha+2\beta\in\mathbb Z$. Thus $m=\alpha-\beta$ and $A=3\alpha$ are integers. Now $|w|^2=A^2/3-Am+m^2$ forces $3\mid A$. Both coordinates are integral. A failing sequence with $\delta\to0$ has a convergent subsequence at fixed size and marked triple. The positive shells prevent coalescence. Reuse the limiting matching.

For a radial potential negative on every nonzero site and absolutely summable there, a missing site within $R_0$ costs at least $\min_{0<|p|\le R_0}|V(|p|)|$ in the sum about zero, minimizing over lattice sites when nonempty. If $V$ is $L$-Lipschitz between matched radii, deduct $ML\eta$ and an absolute bound on the exterior interaction of omitted real points.

## Limits

**ARGUED.** Compactness gives no uniform tolerance as $R$ grows. A triangle and integral shells alone permit arbitrary vacancies. In the paper $V(r)=r^{-12}-2r^{-6}$ has the required sign at spacing $a>2^{-1/6}$. I did not verify the Fourier certificate producing the shell constraints.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use apparent. There is no corresponding discrete distance spectrum for plaquette holonomies.
- Crystallization for inverse-power pair potentials (2026-12-26) · ARGUED, untested outside the source. First look for a competing frame with the same allowed distance set. Extra cosets would obstruct rigidity.
