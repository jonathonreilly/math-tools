---
name: Enlarging a polynomial basis by a residue subgroup jump
does: Use degree separation modulo the base degree to build a mixed-radix basis without cancellation.
use_when: An invariant algebra has a degree filtration and evaluation at one variable equal to zero.
kind: algebraic
field: Modular invariant theory
status: proved
checked: Codex checked the coset and degree argument in the deposited source. The full complete-intersection proof was not replayed.
source: https://doi.org/10.5281/zenodo.25654520 §§4–6 pp. 5–8, whole.lean lines 4140–4178, 4298–4307, 4381–4408, 4626–4641, 5154–5165, 5617–5667, 5884–5918, 6029–6140, 6382–6440
found: 2026-12-26
---

## Statement

PROVED mechanism, stated with the degree inputs explicit. Let $p$ be prime, $M=p^m$, $h\ge1$ integral, $f\in F[x]$ monic of degree $M$ over a field. Let $A\subseteq F[x,Z]$ be an $F[f]$-subalgebra. Write $d(P)=\deg_x P(x,0)$. Assume for each $0\le j<M$ there is a monic-in-$Z$ member of degree $j$ with $d\le jh+M-1$, every nonzero member has leading $Z$-coefficient in $F[f]$, and for $0<\deg_Z P=j<M$ the evaluation is nonzero with $d(P)>jh$.

Then there are generators $G_i$ and radices $q_i>1$ with product $M$ such that the products $\prod G_i^{a_i}$, $0\le a_i<q_i$, form an $F[f]$-basis of the members of $Z$-degree below $M$. Their evaluation degrees are all distinct modulo $M$. Each $q_i d(G_i)$ is a nonnegative combination of $M$ and earlier degrees with earlier exponents below their radices.

## Why it works

CHECKED. Start with $B_0=1$. At stage $t$ there is one $B_j$ per $Z$-degree $j<p^t$, with nonzero scalar leading coefficient, and $d_j$ representing exactly the multiples of $p^{m-t}$ modulo $M$. They span that range by triangular elimination. Expanding the monic witness of degree $j$ gives $d_j\le jh+M-1$ because the coefficient of $B_j$ is scalar and different residue classes cannot cancel.

Take the witness for degree $p^t$ if $t<m$. While its evaluation degree $D$ lies in the old subgroup modulo $M$, subtract a scalar multiple of $f^{(D-d_j)/M} B_j$ with matching residue. Indeed $d_j>D$ would force $d_j\ge D+M$, impossible by both bounds. This strictly lowers $D$ without changing the $Z$ leader. Thus one exits the subgroup. Call the reduced polynomial $G$. The order of $D$ modulo the old subgroup is $q=p^{m-t-v_p(D)}$. Adjoin $G^aB_j$ for $0\le a<q$. Cosets separate their degrees, and $Z$-degrees are consecutive. Matching $qD$ back to an old residue gives the asserted relation by the same size check.

## Limits

CHECKED source correction. In the deposited odd-characteristic case $h=p^k$, $V$ has size $M$, $f=\prod_{v\in V}(x-v)$ and $H(x)=L(x^2)-Q(x)$ with $L$ monic additive of degree $h$ and $Q$ additive. The action is $(x,Z)\mapsto(x+v,Z-(H(x+v)-H(x)))$. The distinct shifts have leading coefficient $(2v)^h$ in degree $h$ for nonzero $v$. This is essential for dividing by their orbit product. The PDF constant shifts can coincide, e.g. a zero shift makes $Z$ invariant but $Z^M$ does not divide $Z$ for $M>1$. The source lower bound is $jh+1$, not the stronger PDF expression. The trace and top-form proofs supplying the inputs were not fully checked.

## Tried on

- Higher-dimensional modular invariant rings (2026-12-26) — ARGUED. Try the Campbell–Shank–Wehlau strategy with successive orbit variables. Kill the extension if two leading terms can cancel at evaluation or the base degree misses the residues.
- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. Distinct polynomial degrees need not separate energies or bound the norm of the change of basis.
