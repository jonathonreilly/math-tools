---
name: Choose the next conditioning pair by reversed defect masses
does: Bound variance on transversals and the return-chain gap using conditional defect ratios.
use_when: The cost of conditioning on a fixed pair can explode after a rare prefix.
kind: decay-and-gaps
field: Approximate counting
status: proved
checked: CHECKED by Codex for the sink argument, normalized energy and trace conversion
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Approximate-counting-of-common-bases-of-two-matroids-September-23-2026/main.pdf §§3, 5–6, coefficient inequalities, transversal variance and trace | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Cell-Bounded-Contingency-Tables-September-24-2026/main.pdf §§4–5, two-lift comparison and transversal variance
found: 2026-12-22
---

## Statement

PROVED · Use $n\ge1$ disjoint pairs. Keep transversals (one per pair) and defects $ij$ (empty $i$, full $j$, all others single). Let $f,\tilde f>0$ on all $n$-subsets agree on transversals, with $q^{-1}f\le\tilde f\le qf$ on defects, $q\ge1$. Let $C$ be total transversal mass, $\mu$ its normalized law, and $c_{ij},\tilde c_{ij}$ the respective defect masses. Use superscript $\sigma$ for totals after fixing any partial transversal, and $z_\sigma$ for its remaining transversal mass. Assume for distinct free indices
$$
 4\tilde c_{ij}^\sigma\tilde c_{ji}^\sigma\le z_\sigma^2,\qquad
 \tilde c_{ij}^\sigma\tilde c_{jk}^\sigma\le z_\sigma\tilde c_{ik}^\sigma .
$$
Require the omission test of [one-hole flow](one-hole-flow.md) for $f$ after each fixing and splitting any next pair into singletons. Multiply defect weights by $w_{ij}\in[C/(4c_{ij}),4C/c_{ij}]$. Let $D$ be the unordered single-exchange energy with the minimum of the two multiplied masses as conductance. Then
$$
 C\operatorname{Var}_\mu H\le n(1+8nq^2)D(H).
$$
In the half-lazy Metropolis chain proposing a uniform selected/unselected pair, the trace on transversals has inverse gap at most $2n^3(1+8nq^2)$.

## Why it works

CHECKED · Set $a_{ij}=(\tilde c_{ij}^\sigma/z_\sigma)(\tilde c_{ji}/C)$. Multiplying the conditional inequalities by their reversed unconditional versions yields $a_{ij}a_{ji}\le1/16,\ a_{ij}a_{jk}\le a_{ik}$. Arcs with $a_{ij}>1$ are acyclic by shortening a shortest cycle. At a sink $k$, $c_{kt}^\sigma/w_{tk}\le4q^2z_\sigma$ for every other free $t$. Split pair $k$ into singletons. Multiply the flow bound by $s_ps_d/z_\sigma$. The two endpoint terms give one, each other term at most $8q^2$. Sum the between-child variances. Different nodes at a common depth disagree at their first fork, so no edge is charged twice there.

If $\Lambda$ is total multiplied mass, the full energy is $D/(2n^2\Lambda)$. Harmonic extension of a trace function makes this $C/\Lambda$ times its trace energy by first-step conditioning. Cancel $C$ to obtain the bound.

## Limits

PROVED · In the common-matroid case use $K=M_1\oplus M_2^*$ for equal ranks and $f=\tilde f=\rho^{n-r_K(S)}$, $0<\rho\le1$. CITED · Brändén–Huh gives the polynomial input for $K$ and its dual. The two-defect inequality is a quadratic determinant, the three-index one follows from a negative Schur complement. The trace can mix despite poor internal defect mixing. I did not check the multiplier-learning induction.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct gap implication. For a proposed finite seam encoding, check the three-index products after conditioning a single patch. A directed cycle of scores above one defeats the pivot rule. The $n$-dependent trace bound alone fails the cutoff test.
- Rapid mixing of basis-exchange walks for matroid intersection, ARGUED · The key missing comparison would eliminate the extra defect states while retaining connectedness.
