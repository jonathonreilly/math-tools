---
name: Pairing projected minimal vectors with a quadratic unit
does: Splits a lattice minimum into two homothetic projected shells and tests their spherical design strength by exact counts.
use_when: A self-adjoint lattice endomorphism satisfies the golden quadratic and the next squared length is at least twice the minimum.
kind: algebraic
field: Euclidean lattices and spherical designs
status: claimed
checked: Codex proved the shell criterion by hand and independently counted every E8 projected inner product in work/golden.py.
source: https://doi.org/10.5281/zenodo.25647122 Supplement E8_IVM_7_5_ArXiv_Preprint.pdf, §6, Theorems 6.1–6.2, pp. 10–12, (31)–(32). General criterion and design check derived here.
found: 2026-12-26
---

## Statement

CHECKED generalization of the paper's E8 calculation. Let \(L\) be a nonzero full Euclidean lattice with squared minimum \(\mu\) and no squared length in \((\mu,2\mu)\). Suppose \(T=T^*\), \(T L\subseteq L\) and \(T^2=T+I\). Put \(S=2T-I,\ P=(I+S/\sqrt5)/2,\ \varphi=(1+\sqrt5)/2\). For minimal vectors \(x\), the value \(t=\langle x,Tx\rangle\) is either 0 or \(\mu\). The two classes project by \(P\) injectively to shells of squared radii
\[
 \frac{\mu}{2}(1-1/\sqrt5),\qquad
 \frac{\mu}{2}(1+1/\sqrt5).
\]
The second shell is exactly \(\varphi\) times the first. The two classes have equal size.

## Why it works

CHECKED. \(T^{-1}=T-I\) also preserves the lattice. The squared lengths of \(Tx\) and \(T^{-1}x\) are \(\mu+t\) and \(2\mu-t\). Both are at least \(\mu\). The empty interval eliminates \(0<t<\mu\). Thus \(T\) maps the first class onto the second with inverse \(T-I\). Now \(S^2=5I\), \(P\) projects onto the \(\varphi\)-eigenspace and \(PT=\varphi P\). A nonzero lattice vector in its kernel would have irrational eigenvalue under an integral matrix in lattice coordinates. This proves injectivity.

PROVED in the source for a particular E8 operator with computational steps. The following check avoids fitting a numerical eigenbasis. Use \(L=D_8\cup(D_8+\tfrac12\mathbf1)\), \(D_8=\{x\in\mathbb Z^8:\sum x_i\text{ even}\}\). The squared minimum is 2 and all squared norms are even. Take
\[
 S=\begin{pmatrix}
 0&-1&1&0&-1&1&-1&0\\
 -1&0&1&0&1&-1&-1&0\\
 1&1&0&0&1&1&-1&0\\
 0&0&0&-2&0&0&0&1\\
 -1&1&1&0&0&1&1&0\\
 1&-1&1&0&1&0&1&0\\
 -1&-1&-1&0&1&1&0&0\\
 0&0&0&1&0&0&0&2
 \end{pmatrix},\qquad T=(I+S)/2 .
\]
CHECKED. \(S^2=5I\). Modulo 2, \(I+S\) consists of all-ones blocks on \(\{4,8\}\) and its complement, zero between. Its row sums are \((0,0,4,0,4,4,0,4)\). Hence \(T D_8\) has uniform fractional part 0 or \(1/2\) and even sum, and \(T(\mathbf1/2)\in D_8\).

CHECKED independently by integer enumeration. Double the 112 roots \(\pm e_i\pm e_j\) and 128 half-sign roots of even negative parity. Split by \((2x)^TS(2x)=\pm8\). For doubled outer vectors \(X,Y\), write \(A=X^TY,\ B=X^TSY\). Their normalized projected dot product is \((5A-B+(B-A)\sqrt5)/32\). At each vertex the counts per sign for \(1,1/2,\varphi/2,1/(2\varphi)\) are \(1,20,12,12\), with 30 zeros.

CHECKED consequence. The normalized shell is an 11-design on \(S^3\). Odd moments vanish. For \(k=1,\dots,5\) the mean \(2k\)-th power of the pair dot product times \(4^k\) is
\[
 [2\cdot4^k+40+24(\varphi^{2k}+\varphi^{-2k})]/120
 =1,2,5,14,42
\]
respectively. These are the uniform values by integrating a coordinate against \(2\sqrt{1-t^2}/\pi\). For each degree \(j\), the squared norm of the difference of empirical and uniform order-\(j\) moment tensors is the empirical pair moment minus the uniform one, since each mixed inner product averages to the uniform value. Hence all tensors agree through degree 11. At degree 12 the scaled values are 133 and 132.

## Limits

The polynomial identity alone does not ensure \(TL\subseteq L\). An intermediate length permits extra shells. The design computation is specific to this example. I did not verify all incidence or physical conclusions in the record.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, worked for bounded polynomial integration only. On SU(2) identified with unit quaternions, the normalized 120 points integrate any polynomial in one link's four real components through degree 11 exactly. The degree-12 discrepancy kills unrestricted substitution even for a single link. CHECKED stronger failure for a fixed rule. Take \(x_0\) one node and \(f(x)=e^{-\beta(1-x\cdot x_0)}\). The discrete mean is at least \(1/120\), while the Haar mean is \(O(\beta^{-3/2})\) by the displayed coordinate density and \(1-t^2\le2(1-t)\). Even relative error at one aligned staple diverges.
- Spherical designs on the three-sphere (2026-12-26) — CHECKED the strength directly. ARGUED, open as a search for smaller designs. Test the pair moments before computing any faces.
