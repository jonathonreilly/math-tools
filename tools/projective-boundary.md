---
name: Extending a line cover past scalar inertia
does: Extend the projective part of a degenerating local system and recover a linear lift only along a section.
use_when: Boundary inertia retains a scalar sign but the desired finite cover parametrizes lines.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED the three inertia powers and the cyclic order-four kernel by hand.
source: https://arxiv.org/pdf/2612.37200v1 §3, Props. 3.1–3.4, pp. 5–6 and §5, Prop. 5.1, p. 9
found: 2026-12-28
---

## Statement

PROVED. For prime $\ell\ge5$, take the smooth projective curve $X^\ell+Y^\ell=Z^\ell$ over $\mathbb Q$, remove the coordinate axes, and on this open use the Legendre elliptic family $y^2=x(x-1)(x-t)$, $t=-(Y/X)^\ell$. The action on lines in the geometric $\ell$-torsion extends uniquely as a projective representation $R$ of the full arithmetic étale fundamental group. For a section locally induced by points at all places, $R\circ s$ lifts to a linear representation with mod-$\ell$ cyclotomic determinant. If $R\circ s$ fixes a line, the section admits a finite étale neighborhood mapping nonconstantly to $X_0(4\ell)$.

## Why it works

CHECKED. The map to the parameter line has ramification $\ell$ at each puncture. CITED Legendre monodromy is unipotent at zero and one and negative unipotent at infinity. Since $(I+N)^\ell=I$ for $N^2=0$ in characteristic $\ell$, the three powers are scalar, with the minus sign at infinity surviving only linearly. For local sections near a boundary point, the finite projective torsor has locally constant isomorphism class by étaleness. Move to a nearby open point to lift it. The compatible projective matrix and determinant have central lifting kernel $\{\pm I\}$. CITED Brauer local-to-global injectivity kills its obstruction.

On the line stabilizer cover take the two distinct rational order-two subgroups $H_1,H_2$ and quotients $\phi_i:E\to E_i$. The kernel of $\phi_2\widehat\phi_1$ has order four but only two elements killed by two, since $\widehat\phi_1(E_1[2])=H_1$ misses $H_2$ off zero. Add the image under $\phi_1$ of the chosen line. This gives cyclic level $4\ell$ on $E_1$. Nonconstant $j$ survives the isogeny and the map extends by properness.

## Limits

The fixed line is a further step. The paper uses quadratic twisting, local conductor computations and CITED modularity in §4 to force it. I did not audit those local computations. Projective extension alone would not suffice.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen.
- Grothendieck section conjecture (2026-12-28) — ARGUED. Try other branched parameter curves. Check projective inertia first and whether the modular target has positive genus.
