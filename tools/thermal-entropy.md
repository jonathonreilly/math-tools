---
name: Equal-determinant splitting of a thermal block
does: Extend triangular entropy bounds to coherent two-branch mixtures while preserving an exact scalar entropy term.
use_when: Two branches share a Kraus index and the squared coherence equals the determinant of their population coefficients.
kind: bound
field: Quantum information
status: proved
checked: Codex checked the endpoint weights, zero cases, sharp example and Kraus substitution by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Classical-capacity-and-entropy-inequalities-for-generalized-amplitude-damping-September-24-2026/paper.pdf §§2.4–2.5, 3, 4.2 and 6, the thermal split and partner channel
found: 2026-12-22
---

## Statement

**PROVED.** Let \(X,Y\) be complex matrices of identical finite rectangular shape, each of Hilbert–Schmidt norm one. Let \(\alpha,\beta,\eta,\delta\ge0\) sum to one and \(\alpha\delta-\beta\eta=K^2\) with \(K\ge0\). Define \(U=\alpha+\beta,\ V=\eta+\delta,\ u=UV-K^2\). With \(S(\rho)=-\operatorname{tr}\rho\ln\rho\) and \(g(u)\) the entropy of \((1\pm\sqrt{1-4u})/2\), the matrix
\[
 T=\begin{pmatrix}\alpha XX^*+\beta YY^*&KXY^*\\KYX^*&\eta XX^*+\delta YY^*\end{pmatrix}
\]
is a state, \(0\le u\le1/4\), and
\[
 S(T)\ge(\alpha+\eta)S(XX^*)+(\beta+\delta)S(YY^*)+g(u).
\]

## Why it works

**CHECKED.** The constraint is the line \(V\beta+U\eta=u\). For \(u>0\) mix its two endpoints \((\beta,\eta)=(u/V,0),(0,u/U)\) with weights \(V\beta/u,U\eta/u\). The Gram factors are respectively
\[
 \begin{pmatrix}KX/\sqrt V&\sqrt{u/V}Y\\\sqrt VY&0\end{pmatrix},
 \quad
 \begin{pmatrix}\sqrt UX&0\\KY/\sqrt U&\sqrt{u/U}X\end{pmatrix}.
\]
Both products preserve the cross block. Swap the second factor's block rows to see the same corner mass product \(u\). Apply the triangular bound then concavity. At \(u=0\) a zero row sum gives ordinary concavity, otherwise \(\beta=\eta=0\) and a single factor works. At \(X=Y\) the tensor product gives equality.

**CITED and PROVED** in §2. For \(M=(A,B;C,0)\) with squared block norms \(x,y,z\) summing to one, the entropy of \(MM^*\) dominates the sum of mass-weighted entropies of the normalized block Grams plus \(g(yz)\), omitting zero masses. To derive it, integrate the log determinant of the direct sum minus that of the full Gram, each regularized as \(I+rG\), against \(dr/r^2\). Equal trace cancels the linear term. Use [skew log-determinant convexity](skew-logdet.md) to diagonalize the two arguments by sign averaging in singular coordinates of \(A\). The resulting scalar deficit at \(x=1\) is concave in \(y,z\) since its integrand is \(\log(1+r)-G_{\sqrt r}(1+ry,1+rz)\). Homogeneity extends this to superadditivity, combining the coordinates. Pad rectangular blocks by zeros.

**PROVED** application. Use columns \(L_i\psi_0,L_i\psi_1\) for a common trace-preserving Kraus family. The cross Gram is the channel on the cross operator, even for nonorthogonal branch inputs. Multiplying columns of a two-state transition matrix by branch probabilities \(1-p,p\) preserves the determinant condition if coherence scales by \(\sqrt{p(1-p)}\) times the square root of its determinant.

## Limits

**ARGUED.** The determinant constraint is needed by this decomposition. Two triangular endpoints with different scalar terms would lose the precise entropy constant. No independent audit of the coding theorem or all capacity statements.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** On a two-channel symmetry reduction check the determinant identity and the common Gram representation first. A lower bound on von Neumann entropy alone runs in the wrong direction for proving high purity.
- **ARGUED · Additivity for qubit channels (2026-12-22), open beyond this class.** Test whether other channels decompose at fixed scalar entropy and whether that entropy is convex in the input population.
