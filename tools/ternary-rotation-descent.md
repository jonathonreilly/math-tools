---
name: Unique descent for rational rotations at three
does: Finds the one body-diagonal half-turn that lowers the denominator height of a rational orthogonal matrix.
use_when: A coset graph should be a tree and local constraints need a unique parent.
kind: local-to-global
field: Arithmetic groups and quantum foundations
status: proved
checked: Codex checked row primitivity, the modulo-nine lift and both height bounds
source: https://hexagonmath.org/2612.08086v1 §§4–5, height theorem and coset tree. Application in §§6–7
found: 2026-12-26
---

## Statement

**PROVED.** Take $g\in SO_3(\mathbb Z[1/6])$. Put $h(g)=\min\{m\ge0:3^mg\text{ integral}\}$. For each of four sign triples $\ell\in\{\pm1\}^3/\pm$ put $R_\ell=2\ell\ell^t/3-I$. At height zero all $gR_\ell$ have height one. At height $m>0$ exactly one has height $m-1$, the others $m+1$. The decreasing line is the reduction modulo three of any row of $3^m g$.

## Why it works

**CHECKED.** Clear denominators. Three squares summing to zero modulo four force all entries even, eliminating powers of two row by row. At positive height choose a column nonzero mod three. Its norm forces all entries nonzero there, so no row vanishes. Each row is isotropic mod three, and orthogonality forces one common line since distinct sign lines have dot product $\pm1$. For a row $r=c\ell+3u$ with $c=\pm1$, its norm modulo nine gives $\ell\cdot u\equiv c\bmod3$. Thus $2(r\cdot\ell)\ell-3r$ vanishes mod nine, saving a denominator even after dividing by three. Every other line gives a nonzero numerator mod three. The involution changes height by at most one. Height zero consists of signed permutations.

## Limits

**CHECKED.** Norm zero mod three alone loses the descent, as $r=\ell$ shows. In the coloring application the two edge subgroups at a subdividing midpoint must coincide. Root at an old vertex to rule out the nonextendible all-one triple. I did not replay the full group identification or Lean project.

## Tried on

- **Yang–Mills (2026-12-26), no direct use seen.** The adjoint of SU(2) acts by rotations, but bounded denominator strata are Haar null. A discrete tree recursion gives no estimate for the continuous integral.
