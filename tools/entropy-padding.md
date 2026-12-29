---
name: Trace padding of a negative-type obstruction
does: Lift an entropy kernel obstruction on positive matrices to states of trace one with a fourth-order correction.
use_when: Trace normalization destroys the witness but signed trace moments can be matched.
kind: counterexample
field: Quantum information
status: proved
checked: CHECKED by Codex via the midpoint spectrum, moment cancellation and an exact sign test.
source: https://doi.org/10.5281/zenodo.25650974 Thm 2.1, §2, eqs. (5)–(7)
found: 2026-12-26
---

## Statement

**PROVED.** For $S(X)=-\mathrm{tr}\,X\log X$ with $0\log0=0$, put $J(X,Y)=S((X+Y)/2)-(S(X)+S(Y))/2$. Take $A=(0,I_2,B_0,B_1,B_2)$ where the $B$ are projectors onto $(1,0),(1/2,\pm\sqrt3/2)$ and $c=(3,3,-2,-2,-2)$. For $0<e\le1/2$ use states $\rho_i=e A_i\oplus(1-e\,\mathrm{tr}\,A_i)$. Then
$$
\sum_{ij} c_i c_j J(\rho_i,\rho_j)=6e\log(32/27)-9e^4/8+O(e^5)
$$
as $e\downarrow0$. At $e=1/3$ it equals $\log(3^3 5^{30}/2^{74})>0$. Thus $J$ fails conditional negative definiteness in every dimension at least three.

## Why it works

**CHECKED.** Distinct projector midpoints have spectrum $(3/4,1/4)$. Before padding the off-diagonal contributions are $18\log 2$, $-36\log 2$ and $24(2\log2-\tfrac34\log3)$. Scaling multiplies their sum by $e$ exactly. For $t_i=\mathrm{tr}\,A_i$ the moments $\sum c_i t_i^j$ at orders $0,1,2$ are $0,0,6$. In $-(1-u)\log(1-u)$ with $u=e(t_i+t_j)/2$, the first surviving term is $-6\cdot6^2 e^4/(12\cdot16)$. This proof works for any finite positive-matrix witness with the same first two cancellations, using its actual second moment.

## Limits

A direct sum requires a spare dimension. The paper's affirmative qubit result uses the constant trace and quadratic determinant of a two-by-two resolvent, so the dimension matters. I did not verify the full harmonic analysis of its Bures powers.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for universal Hilbert compression by $\sqrt J$. Test these five states in a three-state multiplicity block before using that geometry on reduced transfer states. Whether Wilson data realize them is open.
