---
name: Freezing logarithmic relations before taking a limit
does: Force infinitely many changing multiplicative configurations onto a fixed algebraic curve using covolume and two tangent directions.
use_when: Logarithmic points grow with a parameter while their lattice has comparable area.
kind: rigidity
field: Diophantine geometry
status: proved
checked: CHECKED by Codex by Cramer bounds on the relation matrix and an explicit tangent rank test.
source: https://arxiv.org/pdf/2612.41015v1 — Part E, E7.1–E7.2, pp. 73–74 and C2.1
found: 2026-12-26
---

## Statement

PROVED in the five-mark setting. CHECKED sufficient form. Take infinitely many distinct configurations of five real triples $(\lambda_{ij})_{i=1}^3$, $j=1,\ldots,5$, each triple of sum zero and product one. Put $U_j=(\log|\lambda_{1j}|,\log|\lambda_{2j}|)$. Suppose along the sequence

- no three $U_j$ are collinear and the differences generate a discrete rank-two lattice of covolume $\ge cR^2$ for $c>0$, with all differences of norm $\le CR$ at the same positive scale $R$,
- in separate local coordinates on the triple curves, derivatives of $U_1,U_2$ tend to the same vector $d$, and derivatives of $U_3,U_4$ tend to $e$, independent of $d$.

Then infinitely many configurations lie on one irreducible algebraic curve over $\overline{\mathbb Q}$ in the product of the five triple curves.

## Why it works

Divide every two-column minor of the differences from $U_1$ by the lattice area. Each is an integer of modulus at most $C^2/c$. Pass to fixed minors. Cramer's rule with columns 2 and 3 gives two independent fixed integer relations $B U=0$ with row sums zero. Squaring to remove signs gives four Laurent equations $\prod_j\lambda_{ij}^{2B_{kj}}=1$ for $i,k=1,2$. In the paper norm-one units give an alternative to squaring.

CHECKED. Any two columns of $B$ are independent, since a linear combination killing them would give an affine dependence among the other three points. The first four derivative columns of the log equations tend, up to a factor two, to $B_j\otimes d$ for the first pair and $B_j\otimes e$ for the second. They span dimension four. Each factor curve is smooth here (proportional constraint gradients would require all entries equal). Hence local dimension is one eventually. Finitely many algebraic components suffice.

## Limits

This freezes the equations without an effective cutoff. A collapsing normalized covolume or parallel limiting directions breaks the inference. The paper's separate spectral height input [J], finite searches, classification at infinity and quartic bounds were not certified here.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no use seen. No discrete rank-two group of log partition-function ratios with a comparable covolume is known. Replacing discreteness by approximate relations would invalidate the subsequence step.
