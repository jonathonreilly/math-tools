---
name: Affine sampling of a Hessenberg determinant fiber
does: Sample uniformly at a prescribed product-plus-offset determinant while each entry remains affine in the factors for fixed coins.
use_when: A nonlinear product must be represented by random linear observations and the determinant is the only invariant to preserve.
kind: algebraic
field: Finite-field algebra and circuit complexity
status: proved
checked: Codex verified elimination, determinant sign and uniformity of the finite orbit by hand.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000089-unconditional-pke-constant-depth/unconditional-pke-constant-depth.pdf §7.1, proposition preceding Lemma 7.1, p. 11
found: 2026-12-22
---

## Statement

**PROVED** (§7.1, a randomized encoding adapted from earlier work). Over a finite field, fix $h\ge2$, scalars $x_1,\ldots,x_h,c$, and a matrix $N$ with diagonal $x_i$, subdiagonal $-1$, corner $N_{1h}=c$, all other entries zero. Draw independent uniform upper unitriangular matrices $U,V$. Then $UNV$ is uniform among upper Hessenberg matrices with the same subdiagonal and determinant $c+\prod_i x_i$. For fixed $U,V$ every entry is affine in these inputs. The same uniformity applies starting with any such Hessenberg matrix of the given determinant.

## Why it works

**CHECKED**. For each column $j<h$ in increasing order, add multiples of row $j+1$ to earlier rows to clear entries at or above the diagonal there. The subdiagonal pivot is fixed and its row is zero in previous columns. Add earlier columns to the last column to clear its entries in rows two through $h$. The remaining top-right entry equals the determinant since the cofactor sign cancels the $h-1$ negative pivots. Thus each fiber is one orbit. Right multiplication can equivalently use $V^{-1}$, so the uniform group law gives uniform mass on the orbit. Expanding the sparse starting determinant gives the stated product plus corner. In the paper this step restores an affine dependence on the layer beneath a product gate.

## Limits

Uniform counting needs a finite field. The affine assertion treats each factor as a separate input. Identifying one factor with another nonlinear expression changes the degree. Uniform entries separately do not imply a uniform fiber.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct use. The noncompact triangular action has no uniform probability law over the reals and the prescription does not preserve SU(2) link variables.
- Algebraic complexity (2026-12-22) — **ARGUED**, untested for orbit-restricted determinant representations. The first obstruction is whether the desired matrix family has more invariants than its determinant. This gives no lower bound for permanent versus determinant.
