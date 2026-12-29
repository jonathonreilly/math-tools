---
name: Amplifying rank loss through a deleted vertex
does: Force exponential matching degree from a quotient onto all relations by financing a square array of additions with two lists of generators.
use_when: A representation has nested idempotent corners and support measured on disjoint wires.
kind: algebraic
field: Finite semigroups
status: proved
checked: CHECKED by Codex — restriction, joint support and the doubling recurrence by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-exponential-two-way-deterministic-state-lower-bound-for-one-way-liveness-September-25-2026/main.pdf §§2–3 and https://github.com/openai/math/blob/25d68c071b/preprints/An-exponential-state-lower-bound-for-two-way-nondeterministic-complementation-September-25-2026/paper.pdf §4
found: 2026-12-27
---

## Statement

PROVED. Let $B_m$ consist of perfect matchings on two banks of $m$ ports. Glue right to left by index, pair the exposed endpoints of each path and forget internal circles. Rank counts cross-bank pairs. Write $R_H$ for all binary relations on $h=|H|\ge2$ points, composed in path order. If an identity-containing submonoid of $B_m$ maps unitally onto $R_H$, then
$$m\ge L(h)=2^{\lfloor(h-2)/31\rfloor}.$$
If every permutation has a permutation lift, each idempotent $a$ over $I_H\cup\{(x,y)\}$ with $x\ne y$ already costs $c=m-\operatorname{rank}(a)\ge L(h)$.

## Why it works

PROVED. In a rank-$r$ idempotent $e$, number the transversals and suppress its forced outer caps to represent $eB_me$ faithfully on $r$ ports. The through paths of $e^2=e$ connect matching numbers. They are disjoint. Hence modifying straight wires on $J$ in the middle of $e\,1\,e$ affects the same at most $|J|$ reduced wires for every modification. An idempotent moves at most twice its rank defect in indices (outside the two sets of cap indices the straight wire is forced). A minimum-rank idempotent over an image identity gives permutation lifts after reduction, since an idempotent power of a unit lift cannot lose rank.

For $h\ge33$, conjugate $a$ to add $u_i\to z$ and $z\to v_j$ on 33 different points, $1\le i,j\le16$. Sandwich each product by an idempotent over $I_{H\setminus\{z\}}$. Only $u_i\to v_j$ remains. Add these 256 pairs successively, each time sandwiching by the previous idempotent and taking an idempotent power. No added edges compose. In the first reduced coordinates all losses telescope to at most $64c$.

CHECKED. Immediately before one addition let the image be $P$, retain its two endpoints and all untouched points, and let $E$ be the partial identity there. Then $EPE=E$. Restriction on the $PEP$ corner is invertible by $A\mapsto PAP$ since $PAPBP=PABP$ for supported $A,B$. Reduce first at the old lift, then at a minimum-rank lift of $PEP$ there. An idempotent of rank drop $\delta$ in the first reduction has support at most $2\delta$ even after the second sandwich and powering. Its image is a single addition on $h-31$ points. Thus $64c\ge256L(h-31)/2$. Below 33, full-rank idempotents are identities.

## Limits

Surjectivity onto the full relation monoid supplies the fresh corners. Small support for each pair separately would lose the factor 16. I did not audit the state lower bound for all machine conventions.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. A Wilson transfer matrix does not supply this Boolean quotient. Even a rank lower bound would leave the sizes of the small eigenvalues uncontrolled.
- Sakoda–Sipser state-cost problem (2026-12-27) · PROVED in the deterministic manuscript · Matching diagrams realize the automaton and liveness provides the relation quotient. A restricted-alphabet extension must still generate enough endpoint additions and deletions. Test this before applying the rank recurrence.
