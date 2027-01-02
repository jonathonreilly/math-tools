---
name: Residual involutions after fermionization
does: Enumerate candidate lifts and determine their orders from a centralizer and one mixed anomaly bit.
use_when: Gauging one involution changes which other involutions and sector signs are equivalent.
kind: algebraic
field: Chiral conformal field theory
status: conditional
checked: Codex checked the orbit reduction and extension types. The anomaly law and character tables were not independently derived.
source: https://arxiv.org/pdf/2612.35629v1 §3.1 (3.2)–(3.17), §3.3 Tables 8–9
found: 2026-12-26
---

## Statement

PROVED reduction given the CITED extension law. Let $f$ be a gaugeable involution of a bosonic theory with automorphism group $G$. Consider individually nonanomalous involutions $h\in C_G(f)\setminus\langle f\rangle$. In its fermionization assume independent commuting sign operators $s$ (minus on Ramond states) and $p$ (fermion parity), with $Q=sp$ minus precisely on the $f$-twisted sector. Assume the lift group above the residual involution has central kernel $\langle s,p\rangle$ and one lift $u$ with $u^2=Q^\epsilon$ for the mixed anomaly bit $\epsilon$.

Enumerate $h$ up to $C_G(f)$ conjugacy and identify $h$ with $fh$ when both are in the list. A residual class has representatives $u,Qu,pu,Qpu$ before any further identifications. They have order two if $\epsilon=0$, order four otherwise. The generated group is respectively $C_2^3$ or $C_4\times C_2$.

## Why it works

CHECKED. Fixing the first member of the commuting pair reduces simultaneous conjugation to its stabilizer. The residual quotient forgets the factor $f$. Multiplication by $Q$ changes only the twisted sign and multiplication by $p$ interchanges the two parent representatives. Central involutions cannot change the square. If $u^2=sp\ne1$, then $p\notin\langle u\rangle$ and the two factors give all eight elements.

## Limits

ARGUED. Parent conjugacy alone can merge inequivalent pairs. Four lifts need not give four inequivalent orbifolds. Check actions on the resolved modules, especially repeated characters. The extension law is an input, not a way of computing the anomaly from the ordinary group alone.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. This may distinguish twists in a quotient construction. Test whether their action changes the untwisted neutral trace. If only sector signs change, there is no size estimate for that trace.
