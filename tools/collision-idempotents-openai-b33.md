---
name: Quantizing charge averages by collisions
does: Force an indicator’s separate constant coefficient onto a finite grid without positivity.
use_when: Independent charge variables can be identified in pairs while multiplying the corresponding inputs.
kind: rigidity
field: Four-dimensional topology
status: proved
checked: Codex checked the derivative comparison, required number of inputs and finite moment argument.
source: "[Finite multiplicities lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-connected-sum-monoid-of-smooth-homotopy-four-spheres-December-4-2026/build/M-sep.tex#L279-L338)"
found: 2026-12-26
---

## Statement

PROVED. Over an algebraically closed field $K$ of characteristic zero let $U$ be a diagonalizable group with finitely generated character group, torsion order $d$. Let $A$ be functions on a finite nonempty set. For $0\le n\le d+3$ take multilinear $F_n:A^n\to K[U^n]$, permutation equivariant, $F_0=1$. A unit input omits that variable. Identifying any two arguments of $U$ merges their inputs by multiplication. Assume the coefficient of the trivial character in all variables separately equals $\prod_i m(f_i)$, where $m$ takes the constant coefficient of $F_1$. For each indicator $e$,
$$m(e)\in\{0,1/d,\ldots,1\}.$$

## Why it works

CHECKED. In one slot of a test of length $\le d+1$, insert $j=1,2,3$ copies of $e$, giving functions $H_j$. From $H_3(s,s,t)=H_2(s,t)$ the last derivatives agree on the diagonal. Symmetry and restriction to all equal arguments give $dH_1=2\eta=3\eta$. Thus the functions are constant on connected components, by characteristic zero and linearity in indicators.

Write $C=\pi_0(U)$, $|C|=d$. For commuting Boolean variables $E_g$, $g\in C$, define $L$ on squarefree monomials by evaluating $F_j(e,\ldots,e)$ on the listed components, $L(1)=1$. Collision reduces repeated variables. For $P=\sum E_g/d$, separate averaging gives $L(P^j)=m(e)^j$ through $d+1$. Now $\prod_{i=0}^d(P-i/d)=0$. Applying $L$ proves the claim. This last argument also works for any commuting idempotents with the same moment rule.

## Limits

Constant terms after collision differ from separate ones, as $z_1/z_2$ shows. No order or positivity was used. I did not audit the construction of the required skein maps or the later comparison over integral rings.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for generic coupled sectors. Already with two commuting indicators $E_1=E_2$ of mean $1/3$, the first two moments of $P$ coincide, violating the product rule. Check the two-copy identity before inferring discreteness.
- Smooth four-dimensional Poincaré problem (2026-12-26) · CITED use. Finite multiplicities let the paper count whole Galois orbits modulo a prime.
