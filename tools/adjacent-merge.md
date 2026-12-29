---
name: Adjacent projective lines and critical rank reduction
does: Collapses spanning integer forms to at most codimension plus one absolute values and constrains equality.
use_when: A torus maximum cannot increase upon restriction and repeated coordinates cost nothing.
kind: rigidity
field: Diophantine approximation
status: proved
checked: CHECKED by Codex by hand including the second merge. Attainment of the speed minimum is imported.
source: https://doi.org/10.5281/zenodo.25643980 §3 Lemma 1 pp. 4–5 and §5 Theorem 11 pp. 7–8
found: 2026-12-28
---

## Statement

**PROVED.** Given $n$ nonzero integer row vectors spanning $\mathbb Q^r$ with $r\ge1$, there is $u\in\mathbb Z^r$ on which all are nonzero with at most $n-r+1$ distinct absolute values.

For a rational subspace $W\subset\mathbb R^n$ of codimension $c<n$ with no identically zero coordinate, write $\Lambda(W)=\max_{x\in W}\min_i d(x_i,\mathbb Z)$ and $M(v)=\Lambda(\mathbb R v)$. Let $\kappa(s)$ be the infimum of $M$ on $s$ distinct positive integer speeds. The minimum of $\Lambda$ at fixed $n,c$ is $\kappa(c+1)$ and every such collapsing vector in a minimizing space has exactly $c+1$ absolute values. **CITED** [9] in the paper supplies attainment of $\kappa$.

## Why it works

**PROVED.** Take the plane spanned by two independent rows. In cyclic order on its projective line choose consecutive occupied directions. For representatives $a,b$ one sign gives $z=a\pm b$ inside the empty sector. No row lies along $z$. Restrict to the integer lattice perpendicular to $z$. All rows survive, $a,b$ agree up to sign and deleting one preserves spanning. Induct down to rank one. Use the rows of a lattice basis matrix for $W$ to deduce the lower bound. A minimizing speed line times free coordinates attains it. A new speed divisible by all denominators of the finitely many maximizing times strictly reduces $M$ by compactness. Those times are rational breakpoints of a piecewise linear function with nonzero slopes. Hence $\kappa$ strictly decreases, proving rigidity of the count.

**PROVED, conditional.** Suppose $c\ge2$, $\kappa(c+1)=1/(c+2)$ from the lonely runner bound through $c+1$, and every minimizing plane splits as a minimizing line times a free coordinate up to signed permutation. Then all minimizers split into such a line times free coordinates. Each admissible merge must identify exactly two rows and leave a minimizer by strict decrease. Induct on rank. Lift the line classes after a merge back into a plane containing $z$. If the merged class belongs to the line, the other free classes split off, leaving a minimizing plane. If it is free, there are $c+1$ rows in the plane and outside it only the merged pair is parallel modulo the plane. Collinear inside rows already give the conclusion by dimension. Otherwise merge inside. In the second free case the new plane shares only the new forbidden direction with the old one, so all its $c+1$ rows come from outside and are parallel modulo the old plane. This contradicts $c+1\ge3$.

## Limits

**CHECKED.** Restricting to an arbitrary bisector can annihilate a third row. The strict drop excludes extra identifications only at a minimum. The plane premise fails for $c=2,4$ (paper §6). The collapse itself needs no lonely runner conjecture.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct use. Restricting characters to a torus discards noncommuting configurations and controls a maximum rather than their integrated weight.
- Lonely runner conjecture (2026-12-28). **ARGUED, open.** Use the double merge to reduce equality classification to planes when the plane premise holds. It gives no new lower bound on single arbitrary speed lines.
