---
name: Signed incidence balance for projective quadruples
does: Enumerate invariant simple quadruple systems by matching two subset sums of cross-ratio weights.
use_when: An index-two symmetry splits triples into equal classes and block orbits are cheap to classify.
kind: counting
field: Finite designs
status: proved
checked: Codex recomputed the incidence columns and the parity of the return map by hand. No flag enumeration checked.
source: https://arxiv.org/pdf/2612.37396v1 §§3–5, Lemmas 4, 6, 7, Theorem 8 and Corollary 9, PDF pp. 5–9
found: 2026-12-29
---

## Statement

PROVED · Let \(q\equiv1\bmod 4\) be a prime power, \(P=\mathbb P^1(\mathbb F_q)\), \(F\) a subgroup of field automorphisms, \(L=\mathrm{PSL}_2(q)\) and \(G=L\rtimes F\). Count nonempty \(G\)-stable sets of distinct four-subsets of \(P\) in which each triple occurs \(\lambda\) times. Count actual sets, before isomorphism.

Partition \(x\ne0,1\) into orbits of \(x\mapsto1-x,1/x\), then group these classes into \(F\)-orbits \(D\). Let \(w_D\) be the total number of field elements in \(D\). Put \(D\) in \(P_0\) if \(x,x-1\) are squares, and in \(M\) otherwise. With \(\prod_{P_0}(1+z^{w_D})=\sum_j a_jz^j\), the enumerator by index is
\[
\prod_{M}(1+z^{w_D})\,\sum_j a_j^2 z^j-1.
\]

## Why it works

PROVED · Give a triple the determinant square class of a projectivity carrying \((\infty,0,1)\) to it. Permuting that triple preserves sign since \(-1\) is square. The four signs of a normalized block are \(1,\chi(x),\chi(x-1),\chi(x)\chi(x-1)\) for quadratic character \(\chi\). The full projective orbit splits under \(L\) exactly for uniform signs, as the double transpositions and the remaining stabilizer then have square determinant.

CHECKED · The combined full orbit has \(6\binom{q+1}3w_D/24\) blocks by sharp triple transitivity and the 24 orderings. Mixed blocks give two incidences of each sign. Pure halves each give four of one sign. Dividing by half the triples gives columns \((w,w)\) or the pair \((w,0),(0,w)\). The equal totals condition pairs two independent choices of weight \(j\), contributing \(a_j^2z^j\).

## Limits

A generator lifting a field automorphism with nonsquare determinant changes the rule. PROVED · If the group meets the projective group in \(L\) and the generator swaps signs, its first return to a class swaps them precisely when the class orbit length is odd. In the even case the two surviving orbits alternate signs along the orbit. The displayed enumerator assumes sign preservation.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No use seen. Equal triple multiplicity in a finite permutation action supplies no suppression of Wilson excitations.
