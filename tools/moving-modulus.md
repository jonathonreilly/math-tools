---
name: Sumset growth with a moving modulus
does: Amplify weak local cardinality bounds into a linear sumset bound when sparse summands have small gcd and large span.
use_when: Independent choices add, but many blocks may have very few distinct values compared with their sizes.
kind: counting
field: Additive combinatorics
status: proved
checked: Reader checked collisions, threshold split and constants, assuming Olson's inequality
source: https://arxiv.org/pdf/2612.40843 §2 Lemmas 2.1–2.2, pp. 4–5 and application pp. 14–15
found: 2026-12-26
---

## Statement

PROVED. Let $A_i$ be nonempty finite subsets of $\mathbb Z$, $r_i$ positive integers, $R=\sum r_i$, $r_i\le b\le R/8$, $\rho>0$. For each $i$ suppose either
$$|A_i|-1\ge r_i/8$$
or $|A_i|\ge\max(2,\rho r_i)$, $\mathrm{diam}(A_i)\ge r_i/4$ and the gcd of all differences is 1 or 2. Then
$$|\textstyle\sum_i A_i|-1\ \ge\ (R/128)\min(1,\rho R/b).$$

## Why it works

If the first kind carries at least half the mass, ordinary integer addition gives $R/16$. Otherwise keep the remaining mass $U\ge R/2$, translate minima to zero and order sets by increasing maximum $d_j$. For $S_j=A_1+\cdots+A_j$, adding $d_j$ to the largest old element of each occupied residue mod $d_j$ creates a new integer.

CITED Olson bound. In a cyclic group, $0\in D$, $S\ne\emptyset$ imply $|S+D|\ge\min(|S+\langle D\rangle|,|S|+|D|/2)$. CHECKED. Earlier sets lose at most one point on reduction and generate subgroups of size at least $d_j/2$. Thus the gain at $j$ is at least $\min(d_j/2,1+\frac12\sum_{i<j}(|A_i|-1))$. After first reaching mass $U/2$, at least $U/4$ remains since $b\le U/4$. Each later gain is at least $(r_j/8)\min(1,\rho U/b)$ because $|A_i|-1\ge\rho r_i/2$. Sum and substitute $U\ge R/2$.

## Limits

The order matters for collisions. Large common steps can defeat the amplification. The full graph argument also needs disjoint path choices. I did not audit all block-extraction constants.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Distinct integer lengths alone do not bound the signed weight of winding graphs. No direct use.
