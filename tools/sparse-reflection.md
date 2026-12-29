---
name: Realizing a graph reflection by two rational specializations
does: Use a sparse symmetric kernel description and a graph description to impose incompatible bounds on a proposed matrix cost.
use_when: A hard map is encoded by its graph, yet the graph has a sparse defining operator.
kind: counterexample
field: Linear circuits
status: proved
checked: CHECKED by Codex by the Cayley numerator and denominator, graph equations, support count and contradiction threshold. The two specializations are algebraic.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §8, signed bit matrices and the reflection argument, with §§6–7.
found: 2026-12-26
---

## Statement

PROVED · Let \(A\) be real symmetric of width \(w=2r\), with \(h\) nonzero unordered off-diagonal pairs. Suppose \(\ker A=\{(Bv,v)\}\) with \(B\in GL_r(\mathbb R)\). Write \(R=2P_{\ker A}-I\). Any proposed [tensor price](tensor-prices.md) with transpose and inverse symmetry, [feedback and algebraic specialization](coefficient-boundary.md) and the [pair and pivot bounds](one-port.md) would satisfy
\[
 2p(B)-4w\le p(R)\le \tfrac32h+2w.
\]
The proof constructs examples contradicting these requirements. Its unconditional consequence via packing is that some nonmonomial complex invertible matrix admits a [strict tensor saving](tensor-binomial.md).

## Why it works

PROVED · Take a product \(K(e)\) starting with \(I+e\operatorname{diag} A\), then one factor \(I+eA_{ij}(E_{ij}+E_{ji})\) per supported pair. Thus \(K(0)=I,\ K'(0)=A\), and generically \(p(K)\le3h/2\). For fixed generic \(t\), let \(Q=(K-I)/e\). Form the cell
\[
 \begin{pmatrix}mI&K\\vI&sK\end{pmatrix},\qquad
 m=(e-t)/(e+t),\quad v=2et/(e+t)^2,\quad s=t/(e+t).
\]
CHECKED · Its scalar mixing determinant is \(-s\), so it costs at most \(2w\) beyond \(K\). Closing the state gives \((mI+(v-ms)K)(I-sK)^{-1}\). Numerator and denominator are \(e/(e+t)\) times \(I+tQ\) and \(I-tQ\). Exclude \(t=0\) and signed reciprocals of nonzero eigenvalues of \(A\). For each remaining \(t\) the determinants at \(e=0\) after cancellation are nonzero. Exclude the finitely many bad \(e\) and specialize the **output** to zero. The bound is uniform in \(t\). Now put \(z=1/t\) and specialize \((zI+A)(zI-A)^{-1}\) at zero. On zero eigenvalues the rational function is 1, elsewhere its value is \(-1\). The limiting cell itself would have a singular feedback denominator.

On the graph side \(R_{+,-}=2B(I+B^\top B)^{-1}\) and its transpose are invertible. For \(y=Rx\), pivot in the ordering that makes these the diagonal blocks to obtain \(V:(x_-,y_-)\mapsto(x_+,y_+)\), costing at most \(4r\) extra. Sums lie on the graph and differences on its orthogonal complement, so simultaneous sum and difference changes expose \(B\oplus(-B^{-\top})\) at a further cost of at most \(4r\). This gives the lower bound.

## Limits

Symmetry supplies a semisimple zero and an orthogonal reflection. The price inequalities are conditional. Here is the contradiction family to show why they are useful. Let \(C=E_{21}\) of order two, \(Z=\operatorname{diag}(1,-1)\), \(X\) the swap. Put \(D_1=C,\ D_{j+1}=C\otimes I+Z\otimes D_j,\ T_j=I+D_j\). Then \(D_j^2=0\). Exchange each lower input with its output in \(T_1\otimes T_j\). All intermediate basis tests pass by unit triangular principal minors. The result is \(T_{j+1}\) up to signs since \(T_j^{-1}=I-D_j\). Thus \(p(T_j)=j2^{j-1}\).

For \(d\ge1,\ N=2^{d+1}\), take \(\Gamma=X\otimes I+Z\otimes D_d\). It squares to identity. Left multiply by \(X\otimes I\) and conjugate on each last-bit string \(b\) by \((XZ)^{-|b|}\) on the first bit. Each raising term changes weight by one, leaving \(I_2\otimes T_d\). Thus \(p(\Gamma)=dN/2\). Put \(J=\bigotimes_{i=1}^{d+1}(Z^{i-1}X)\). Prefix signs cancel the sign of each transposed raising term, giving \(J\Gamma J^{-1}=\Gamma^\top\), \(J^\top=\pm J\).

With \(w=N^2\), the symmetric matrix \(A=(J\otimes J)(\Gamma\otimes I-I\otimes\Gamma)\) has \(h\le(d/2+1)w\) by counting the \(N\) first-bit flips and \(dN/2\) raises in each copy. Its kernel is the fixed space of \(\Gamma\otimes\Gamma\). Split by parity of the first factor. This involution switches parity and has off-diagonal blocks \(B,B^{-1}\), yielding the graph and \(2p(B)=dw\). Thus \(d\le3d/4+15/2\), impossible for \(d>30\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The final reflection retains the kernel and forgets the magnitude of every nonzero eigenvalue. Replacing \(A\) by \(\epsilon A\) leaves the reflection fixed while collapsing any positive gap.
