---
name: Isolating an identity coefficient with cyclic coordinates
does: Turns a binary one-sided inverse into a rational projection of trace above its modular factorization width.
use_when: A nonzero coefficient of a defect is known but lifting the whole defect to a positive operator is unjustified.
kind: construction
field: Group von Neumann algebras
status: proved
checked: Codex · Checked translated supports, products in order, trace and the binary scalar specialization.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-the-Group-Ring-Determinant-Conjecture-September-23-2026/paper.pdf §2, coefficient separation, §5 assembly. Alternative input https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Group-Algebra-That-Is-Not-Directly-Finite-October-4-2026/direct-finiteness.pdf §§2 and 7
found: 2026-12-27
---

## Statement

PROVED · Let $XY=I_d\ne YX$ over $\mathbb F_2[H]$, with $d\ge1$ and $H$ a discrete group. Set $C=I_d-YX$, choose a nonzero coefficient $h_0$ in $C_{ij}$ and write $h_0^{-1}C_{ij}=1+\sum_{s\in S}s$, $1\notin S$. In $G=(\bigoplus_H C_3)\rtimes H$, with left translation of indices, there is an orthogonal projection $P$ of size $d+1$ over $\mathbb Z[1/3][G]$ with
\[
 3^{1+|S|}P\ \text{integral},\qquad
 \tau(P)=d+\tfrac13(2/3)^{|S|},
\]
where $\tau$ sums the identity coefficients on the diagonal. Modulo two it factors through $d$ columns.

## Why it works

For generator $z_h$ of coordinate $h$ put $p_h=(1+z_h+z_h^2)/3$ and $p=p_1\prod_{s\in S}(1-p_s)$. Set $P=\operatorname{diag}(I_d,p)$. CHECKED · Each conjugate $sps^{-1}$ contains $p_s$, so $psp=0$ even if the other coordinates overlap. Distinct coordinates in the original product give the displayed trace. Let $f$ be the row supported at $i$ with value $\bar p h_0^{-1}$ and $w$ the column at $j$ with value $\bar p$, bars denoting binary reduction. Then $fCw=\bar p$, $XC=CY=0$ and $C^2=C$, so
\[
 {X\choose fC}\begin{pmatrix}Y&Cw\end{pmatrix}=\bar P.
\]
A finite characteristic-two field input of degree $d$ is converted by the regular representation over $\mathbb F_2$.

## Limits

CITED · The paper takes its one-sided inverse from the characteristic-two companion. ARGUED · The later torsion-free manuscript instead supplies a scalar binary input, hence $d=1$ and a size-three output in projection-shears. The added cyclic coordinates have torsion. The trace surplus can be exponentially small. I have no explicit matching or list $S$ for that substitution.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed as a direct localization. For a finite list of unwanted translations the trace price is explicit. If the list grows with the cutoff this probe loses uniform mass, and adding independent cyclic coordinates changes the theory.
