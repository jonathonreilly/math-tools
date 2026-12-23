---
name: Singletons forced by tight pair counts
does: Turn a tight degree budget into a lower bound on unique link columns.
use_when: Several low-degree points saturate every incident pair bound.
kind: counting
field: Covering designs
status: proved
checked: CHECKED by hand via disjoint block positions and Lean for the supplied upper witness only
source: https://hexagonmath.org/2612.05816v1 §1 pp. 1–2
found: 2026-12-22
---

## Statement

PROVED in the source for $(v,k,t)=(17,9,4)$. CHECKED general form. In a multiset of $b$ blocks of size $k>1$ on $v$ points suppose every pair occurs at least $\lambda>0$ times, every point has degree at least $r$, and $r(k-1)=(v-1)\lambda$. If $b<3r-2\lambda$, then in the link of any degree-$r$ point $x$, every other degree-$r$ point has a column distinct from **every** other column. Hence there are at least $v-1-(bk-vr)$ singleton columns. Rows count positions, even for repeated blocks.

## Why it works

For a minimum, the sum of incident pair counts leaves zero slack. If minimum $y$ and another point $z$ have the same column, the $\lambda$ rows through $xy$ also exhaust $xz$ and $yz$. Outside them the three stars are disjoint, demanding $\lambda+3(r-\lambda)$ positions. At most $bk-vr$ points exceed the minimum. For $b=27,k=9,v=17,r=14,\lambda=7$ this forces eleven singletons.

## Limits

The opposite bound of eight needs extra structure. CITED in §1 and obtained by a separate finite search in §§2–3, which I did not replay. At equality three disjoint residual stars fit the numerical budget. CHECKED the §3 upper witness with a Lean incidence-mask test in this reading batch.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No use seen. Uniform positive pair multiplicities have no evident counterpart for signed plaquette expansions. A natural target is sharp covering numbers just above the Schönheim bound.
