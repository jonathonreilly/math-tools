---
name: Amortizing a basis exchange along one shared coordinate
does: Force exact invariance under a legal scalar pivot by repeating it inside a chain with only one boundary pivot.
use_when: A proposed additive cost undercharges compositions or charges a bounded fee for a reversible change of interface.
kind: rigidity
field: Algebraic complexity
status: conditional
checked: CHECKED by Codex by the two chain recurrences, determinant conditions and tensor-square scaling. A conditional step in a contradiction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §7, one-coordinate intersection, scalar pivots and dense pairs.
found: 2026-12-26
---

## Statement

PROVED · This is a test for the [price axioms](tensor-prices.md) including inverse symmetry and the [feedback inequality](coefficient-boundary.md). The global axioms are ultimately inconsistent. Under them, composing two invertible calls sharing precisely one coordinate costs their price sum. If \(K=\left(\begin{smallmatrix}A&C\\B&D\end{smallmatrix}\right)\) is invertible with both diagonal blocks invertible and \(D\) of width \(r\), exchanging the state inputs and outputs gives
\[
 K'=\begin{pmatrix}A-CD^{-1}B&CD^{-1}\\-D^{-1}B&D^{-1}\end{pmatrix},
 \quad p(K')\le p(K)+4r,\qquad p(K')=p(K)\ \text{if }r=1.
\]
A scalar exchange is legal precisely when the two exchanged lists of forms are bases. In particular a dense invertible two-coordinate matrix would have price at most \(3/2\) in unit shear prices.

## Why it works

PROVED · Place widths \(a,b\) on two axes of an \(a\times b\) grid. Run the designated first-axis fiber last and the designated second-axis fiber first in their respective stages. They meet in the desired single port. Any discount on their product would lower the exact tensor price. Subadditivity gives the other direction.

For the fee bound send each auxiliary pair \((y,z)\) to \((\beta y+z,y+z)\), apply \(K\) to data and the second register, then on the auxiliary pair apply \(\left(\begin{smallmatrix}1&1-\beta\\1&-\beta\end{smallmatrix}\right)\). Choose \(\beta\ne0,1\) avoiding zeros of the direct data determinant, nonzero at zero since there the direct block is \(K\). Closing the last register to its input forces the state output of \(K\) to equal \(y\). The denominator is \(\beta D\), the overall pivot determinant \(\det A/\det D\). Two auxiliary pair operations cost at most four per port by elimination.

CHECKED · With \(D=d\ne0\) scalar, run \(l\) copies with fresh data and \(w_j=Bx_j+dw_{j-1}\). Each extension shares one coordinate so costs add. The full direct block is triangular with diagonal \(A\), the boundary block \(d^l\). Pivot once at the boundary. Solving \(w_{j-1}=d^{-1}(w_j-Bx_j)\) gives the reverse chain of \(l\) copies of \(K'\). Its direct diagonal \(A-Cd^{-1}B\) is invertible by Schur complement. Hence \(l|p(K)-p(K')|\le4\) for every \(l\). Both basis tests are needed.

## Limits

For the dense-pair consequence normalize to \(B(u)=\left(\begin{smallmatrix}1&1\\1&u\end{smallmatrix}\right)\), \(u\ne0,1\), and put \(\lambda=1/u\). On four forms let \(J(a,b,c,d)=(b,c,d,\lambda a)\). The transition from these inputs to their sums with \(J\) costs at most four by feedback on \(\left(\begin{smallmatrix}I&J\\ I&0\end{smallmatrix}\right)\). Swap second forms between lists, add the new second into the first input and swap back. Repeat with fourth and third. Intermediate determinants are 1 or \(1-\lambda\). Two paid shears give cost at most six. Reorder the final input as \((a+b+c,b,d,c+d+\lambda a)\) and output as \((b+c,b+a,d+\lambda a,c+d)\). Their difference is \(\Delta a\), \(\Delta=(-1,1,\lambda,-\lambda)^\top\), with \(a=(1,-1,1,-1)\cdot{\rm input}/(1-\lambda)\). Scale rows by \((1-\lambda)/\Delta_i\) and columns by alternating signs, then scale rows by \((u,u,u,1)\), columns by \((1,1,1,\lambda)\). This gives \(B(u)^{\otimes2}\) in row order \(10,01,11,00\), column order \(01,10,11,00\). Thus \(4p(B(u))\le6\). This is a necessary consequence for a putative cost, never a fractional circuit count.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Joining two slabs shares a whole boundary. Even an exact one-port calculation supplies no additivity across that interface.
