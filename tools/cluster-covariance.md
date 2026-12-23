---
name: Conditioned covariance after successive subtractions
does: Compare two cluster covariances even after subtracting the parts accounted for by an ordered list of other sites.
use_when: An exploration repeatedly removes alternative paths and Harris positivity alone loses the comparison.
kind: comparison
field: Percolation
status: proved
checked: Codex checked the telescoping identity, the path obstruction and a triangle by hand. Full induction and Lean development not replayed.
source: https://raw.githubusercontent.com/anthropics/formal-math/795efb86f191735c5481675763537cfb4ff37e55/percolation/summary.pdf Definition 2.4, Theorem 2.5 and §3.3, and https://nitromannitol.github.io/site-percolation-7d3f2/ under Conditional covariance inequalities
found: 2026-12-22
---

## Statement

**PROVED** Use a finite set of sites with finitely many independently open labelled hyperedges of probabilities strictly between zero and one. Each open label connects its entire incident set. Write $C_x$ for the vertex cluster including $x$. Fix $Y$ and pairwise distinct $x,o,v,d_1,\ldots,d_l$ outside $Y$. For increasing $f:2^V\to\mathbb R$, let
$$h_0(u)=\operatorname{Cov}(f(C_x),1_{\{u\in C_x\}}\mid x\nleftrightarrow Y).$$
Set $B_j=Y\cup\{x,d_1,\ldots,d_{j-1}\}$, $c_j(u)=P(u\in C_{d_j}\mid d_j\nleftrightarrow B_j)$ and
$$h_j(u)=h_{j-1}(u)-c_j(u)h_{j-1}(d_j).$$
Then $h_l(o)\ge P(o\in C_v\mid v\nleftrightarrow B_{l+1})h_l(v)$. The bond proof allows increasing functions of the cluster's open edges. Here the general version uses vertex sets.

## Why it works

**PROVED** Reveal $C_Y$ under the conditioning and let $U$ be its complement. The remaining labels disjoint from the revealed cluster are fresh. Keep every coefficient fixed at its original conditional value. Inside $U$ replace connection to $x$ by connection to any marker in $\{x,d_1,\ldots,d_l\}$. The correction for each first marker is a covariance with that marker as new source and only the later list. This accounts for the triangular subtraction. The part left over compares two independent explorations using stopped Harris and a four-functions inequality on label sets. Projecting labels down to reached vertices can destroy intersections.

**CHECKED** Write $A f=E[E[f(C_x)\mid C_Y]\mid C_x]$ in the conditioned law. For any linear combination $g(C_x)$ of the tested indicators, the tower law gives $\operatorname{Cov}(f,g)=E[\operatorname{Cov}(f,g\mid C_Y)]+\operatorname{Cov}(Af,g)$. A coefficient depending on $U$ invalidates this identity for the intended fixed $g$. The source iterates it using monotonicity and finite-state regeneration. On a fair triangle with $f=1_{\{v\in C_x\}}$, both connections occur in four states out of eight, each in five. Thus the level-zero excess is $(32-25)/64-(15/64)/3=1/32$.

## Limits

The independent fair path $o-x-v$ with the same test has zero left covariance and positive right variance. The conditioned coefficient is zero, the unconditioned one $1/4$ would fail. Regeneration via all closed boundary edges need not be uniform in size. Use the sign after telescoping, never that regeneration probability as a continuum rate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Try the fixed-coefficient identity for two gauge-invariant slab algebras and a signed sum of boundary responses. Test whether the conditional-mean operator preserves the proposed cone for two adjacent plaquettes with one shared link. A sign reversal or a need to divide by the regeneration rate kills the transfer. The identity alone works for U(1) too.
- Critical random-cluster continuity (2026-12-22) — ARGUED. For cluster weight above one first check the level-one inequality with wired boundary. Independent labels are a real extra hypothesis.
