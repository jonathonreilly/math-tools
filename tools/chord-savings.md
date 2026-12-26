---
name: Divisibility forces sparse chord endpoints
does: Convert a common divisor of path savings into a linear bound on the number of active vertices.
use_when: An additive induction loses vertices when attainable lengths fall into one residue subgroup.
kind: counting
field: Extremal graph theory
status: proved
checked: CHECKED by hand here, the two-chord congruence, forest charge and the modular sumset alternative.
source: https://arxiv.org/pdf/2612.39949 Lemma 2.2, pp. 4–5 and §2.3, pp. 6–7
found: 2026-12-26
---

## Statement

**PROVED.** Let \(P=v_0\dots v_N\) be a simple path, \(F\) a set of distinct chords of span at least two, \(B\) the set of \(N\) minus lengths of all simple endpoint-to-endpoint paths in \(P+F\). If \(g\ge1\) is an integer dividing every element of \(B\), and \(D=\max B\), then at most \(14D/g\) vertices meet chords. For \(g\ge3\) there are at most \(3D/g\) chords.

If \(A\subset[0,d]\cap\mathbb Z\) contains \(0,d\), \(d\ge D,\ d>0\), then either
\[
 |A+B|-1\ge |A|-1+\tfrac32(|B|-1)
 \quad\text{or}\quad |A+B|-1\ge |V(F)|/14 .
\]

## Why it works

**CHECKED.** A chord \([a,b]\) saves \(b-a-1\). Two crossing chords \(a<a'<b<b'\) can traverse the common section backwards. Their combined saving is the sum minus \(2(b-a')\). Hence \(a'-a\equiv1\pmod{g/\gcd(g,2)}\). For \(g\ge3\) color residues around this cycle in at most three colors. Same-color intervals are laminar up to shared endpoints. Give each weight (span minus one) divided by \(g\). A parent exceeds the sum of its maximal proper children's weights by at least one, by integrality and disjoint interiors. Roots are simultaneously usable. For \(g\le2\) greedily keep a longest interval of span \(l\) and discard all meeting it. Their endpoints occupy at most \(3l+1\le7(l-1)\) positions.

Reduce modulo \(d\). Each \(d+b\) is above the least representative of its attained residue. Thus \(|A+B|\ge|B|+|\bar A+\bar B|\). **CITED** Kneser's theorem for stabilizer \(K\) gives the latter sumset size at least \(|\bar A+K|+|\bar B+K|-|K|\). If \(\bar B\) meets two cosets, the last two terms give at least \((|B|-1)/2\). Else \(g=d/|K|\) divides \(B\) and \(|K|\ge D/g\).

## Limits

**ARGUED.** The hypothesis covers all simple paths. Testing single chords misses the crossing congruence. I did not check every constant in the separate cross-edge induction.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** Winding lengths in a character expansion occur with weights and signs. Counting possible lengths does not control their sum.
- **Verstraëte's circumference conjecture (2026-12-26), ARGUED, partial direction.** As posed in the source §1, replace the Hamilton cycle by a longest cycle. If a positive fraction of its vertices already meet chords, deleting a cycle edge and applying the source's Theorem 1.3 gives linearly many lengths in the circumference. The hard case has most extra neighbors outside the cycle. Before treating an exterior path as a weighted chord, test whether two supposedly compatible paths share an internal vertex.
