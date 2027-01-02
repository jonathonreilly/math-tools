---
name: Splitting a scalar walk phase between coin channels
does: Replace scalar defects by relative coin phases without changing position statistics and bound the coherence change.
use_when: A one-dimensional shift follows a coin and position marginals conceal a change in an internal observable.
kind: comparison
field: Quantum walks
status: proved
checked: Codex multiplied the four transition amplitudes and checked the coherence bound.
source: https://arxiv.org/pdf/2612.35956v1 §III A Eqs. (26)–(33), pp. 5–6
found: 2026-12-26
---

## Statement

PROVED, applying a CITED walk equivalence. On $\mathbb Z$, use a Hadamard coin followed by shifts up to $j+1$, down to $j-1$. For any phases $|z_j|=1$ compare coins $z_j H$ and $D_j H D_j$, $D_j=\operatorname{diag}(1,z_j)$. Choose phases $f_j/f_{j-1}=z_j^{-1}$. The second step operator is $G U_1G^*$ with $G_j=\operatorname{diag}(f_{j-1},f_j)$. Start the second walk at $G\psi$ when the first starts at $\psi$. Position probabilities $p_j$ then agree at every time. With first amplitudes $(a_j,b_j)$ and reduced coin off-diagonals $\gamma_1,\gamma_2$,
$$
\gamma_2-\gamma_1=\sum_j(z_j-1)a_j\bar b_j,\qquad
|\gamma_2-\gamma_1|\le\tfrac12\sum_j|z_j-1|p_j .
$$

## Why it works

CHECKED. Ratios of arrival to departure phases are $z_j^{-1},1,1,z_j$ in row order. Multiply entrywise into the first coin. At a fixed site the coherence acquires $f_{j-1}\bar f_j=z_j$. Use $2|ab|\le |a|^2+|b|^2$.

## Limits

Identical initial coins suffice at one nondefective starting site up to global phase. On a cycle this choice of periodic $f$ requires trivial product of phases. The unitary need not split across coin and position. I did not check the velocity residues or numerical phase scan.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No gap use seen. A periodic winding phase already obstructs this diagonal gauge, and a unitary equivalence alone cannot change a spectral gap.
