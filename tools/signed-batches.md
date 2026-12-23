---
name: Counting sparse sets by signed neighborhood samples
does: Reaches a single logarithm in the independent-set size by using common-neighbor control with variance.
use_when: A spectral estimate holds for subsets and sufficiently high codegrees are small.
kind: counting
field: Pseudorandom graphs
status: proved
checked: CHECKED the covariance identity and the high-overlap tail mechanism by hand.
source: https://hexagonmath.org/2612.05744v1 §1 counting theorem and §§4–6, tail, variance and cover lemmas
found: 2026-12-22
---

## Statement

PROVED. Fix $B>1,\eta,C>0$ and integer $a\ge2$. In a simple graph on $M\le Q^B$ vertices put $d=M/Q$, $\max(\sqrt d,Q^\eta)\le D\le d$. Suppose every vertex subset $U$ satisfies
$$\sum_y (|N(y)\cap U|-|U|/Q)^2\le CD^2|U|,$$
and any $a$ distinct vertices have at most $DQ^{-\eta}$ common neighbors. For sufficiently large $Q$ the number of independent $m$-sets is at most $(C_0 QD/m)^m$ for $m\ge A Q\log Q$, with $A,C_0$ and the threshold depending only on the fixed parameters.

## Why it works

CHECKED. For a target set $S$ of size $u$ define $M_y=N(y)\cap S,\ \nu_y=Q|M_y|/u,\ \theta_{yz}=Q|M_y\cap M_z|/u$. Use $r$ independent batches of $l$ uniform draws with replacement from $S$, with $r$ even. Multiply the scores $1-Q|{\rm batch}\cap M_y|/l$ counting repetitions. The product has mean $g_y^r$ for $g_y=1-\nu_y$ and covariance with the product at $z$ equal to
$$(g_yg_z+(Q/l)(\theta_{yz}-\nu_y\nu_z/Q))^r-(g_yg_z)^r.$$
This follows by isolating equal draw indices in a batch. If $h$ indices have $\theta_{yz}\ge w$ and $hw/\nu_y>2a$, counting ordered distinct $a$-tuples among neighbors at points of $M_y$ gives $|M_y|(hw/(2\nu_y))^a\le h^a DQ^{-\eta}$. This excludes a large tail when $u$ is near $QD$ and $w$ exceeds a small inverse power of $Q$.

PROVED. High powers suppress small overlaps. Sum scores over neighbors in the current candidate set. Use fresh repeated medians to retest the whole initial candidate set each round so earlier errors need not accumulate. Encode batches and threshold counts, cover most of a sparse set and count successive records.

## Limits

ARGUED. Variance alone does not justify the tail step. I checked neither all exceptional-set estimates nor the final enumeration or Ramsey applications.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. In replica sampling, test whether fixed-order joint overlaps of exceptional regions actually gain a power of resolution. Coincident or gauge-equivalent regions can invalidate this hypothesis. No graph model satisfying it is identified.
- Multicolour Ramsey bounds (2026-12-22). PROVED applications in §§7–8 via sampling and relabelling.
