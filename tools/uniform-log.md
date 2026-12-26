---
name: Uniform logarithmic saturation of closed subgroups
does: Put a fixed power of the logarithmic span of every closed subgroup back inside that subgroup.
use_when: The subgroup varies and its logarithm lattice can be thin or rank deficient.
kind: algebraic
field: Local fields and Lie theory
status: proved
checked: CHECKED here by Cayley–Hamilton on the subgroup lattice and the BCH valuation loss at two
source: [Family 286, §6, uniform logarithm lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmeticity-of-twisted-finite-correspondences-for-lattices-over-local-fields-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Work in a sufficiently small compact open subgroup $W=\exp\Lambda$ of a linear $p$-adic Lie group. Use a full $\mathbb Z_p$ lattice of rank $N>0$ in an inverse matrix exponential/logarithm chart with convergent BCH, $\log\operatorname{Ad}(h)=\operatorname{ad}(\log h)$ and $(\operatorname{Ad}(h)-1)\Lambda\subset p\Lambda$ for $h\in W$. For every closed subgroup $H\subseteq W$, put $M=\operatorname{span}_{\mathbb Z_p}\log H$. Then
\[
 \exp(p^c M)\subseteq H,\quad
 c=2+\max(0,\sup_{k\ge1}(v_p(k)-\lfloor k/N\rfloor)).
\]
In dimension zero take the trivial chart.

## Why it works

CHECKED. $A=\operatorname{Ad}(h)-1$ preserves $M$ for $h\in H$. Every nonleading characteristic coefficient on the ambient space lies in $p\mathbb Z_p$. Cayley–Hamilton thus gives $A^NM\subset pM$ even for a nonsaturated $M$. The logarithm series loses at most $c-2$ digits, giving $[M,M]\subseteq p^{2-c}M$. For $L=p^c M$ each bracket gains two digits. In degree $m\ge3$ the Dynkin denominators lose at most $m-1+v_p(m)$ since $k$ nonempty blocks lose at most $m-k$ from factorials and $v_p(k)\le k-1$. The net $m-1-v_p(m)$ is positive and grows. Degree two gains at least one even at $2$. Thus BCH adds modulo $pL$. Choose finitely many logarithms generating $M$. Products of the corresponding $p^{c+j}$ powers correct any discrepancy in $p^jL/p^{j+1}L$. Closedness takes the limit.

## Limits

$A\Lambda\subset p\Lambda$ by itself does not give $AM\subset pM$. The dimension-dependent iteration matters. CITED input here is the Dynkin series. I did not audit its surrounding panel reconstruction.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. This uses an ultrametric filtration. The real Wilson coupling does not supply a comparable gain of digits.
