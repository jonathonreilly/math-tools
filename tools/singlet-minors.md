---
name: Detecting a second singlet from three diagonal measurements
does: Bounds global purity loss from a family of two-dimensional compressions, using three real pairing weights per compression.
use_when: Four fundamental SU(2) legs have fixed exterior labels and diagonal contractions are easier than signed recouplings.
kind: decay-and-gaps
field: SU(2) invariants and transfer operators
status: conditional
checked: Codex derived this extension. Lean checked the polynomial identities and scalar bounds. The operator argument is by hand.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dky-turaev-viro-link-complements.html §5, DU 2.4 motivates using a complete filling space. The determinant test is developed here.
found: 2026-12-28
---

## Statement

**CHECKED** extension inspired by the filling basis, with no claim of priority. Let $A\ge0$ be trace class with trace one. Choose a finite or countable family of mutually orthogonal planes in its Hilbert space. In each take unit vectors $x,y,z$ with real pairwise inner products $-1/2$. Only the planes must be orthogonal to one another. They need not reduce $A$.

For one plane write $a=\langle x,Ax\rangle$, $b=\langle y,Ay\rangle$, $c=\langle z,Az\rangle$ and
$$
s=\tfrac23(a+b+c),\qquad
\Delta=\tfrac13\big[2(ab+bc+ca)-a^2-b^2-c^2\big].
$$
If the compression is real in the basis $x,(y-z)/\sqrt3$, its two eigenvalues are
$$
e=\frac{2\Delta}{s+\sqrt{s^2-4\Delta}},\qquad l=s-e .
$$
Set $e=0$ and $\Delta/s=0$ when $s=0$. For real compressions set $E=\sum e$, $D_*=\sum\Delta/s$. Then $D_*\le E\le 2D_*$ and $E\le 1/2$. Delete a smaller eigenline in each plane. Keep the entire orthogonal complement of the planes. Let $P$ project onto the retained space and $L_{\rm keep}=1-\operatorname{Tr}[(PAP/(1-E))^2]$. For $L=1-\operatorname{Tr}A^2$,
$$
2E(1-E)\ \le\ L\ \le\
1-(1-E)^2(1-L_{\rm keep})\ \le\ 2E+L_{\rm keep}.
$$
The lower bound also works for any partial sum of $E$. For complex compressions the upper bound alone survives using the real parts as explained below.

**CHECKED** a probability test that needs no eigenvectors. For the chosen planes let $q_j=a_j+b_j+c_j$, $M=\sum q_j$ and $S=\sum s_j=2M/3$. For $M>0$ draw an exterior label $j$ with law $q_j/M$. Conditional on that **same** label, draw twice independently from $(a_j,b_j,c_j)/q_j$. Let $H$ be the match probability. These are valid weights since $\tfrac23(xx^*+yy^*+zz^*)$ resolves the plane identity. For real compressions,
$
D_* = M(1/2-H),\qquad
3S(1/2-H)=2D_*\le L\le 4D_*+L_{\rm keep}.
$
A real rank-one state has $H=1/2$ on every occupied plane. Equal weights give $H=1/3$. For $S=0$ the test costs zero. This is a conditional probability calculation. Two independent unconditioned draws retained only on equal exterior labels would instead sample $j$ proportionally to $q_j^2$.

## Why it works

At a four-leg SU(2) vertex take $\varepsilon_{01}=-\varepsilon_{10}=1$ with other entries zero and
$$
x_{ijkl}=\varepsilon_{ij}\varepsilon_{kl}/2,\quad
y_{ijkl}=\varepsilon_{ik}\varepsilon_{lj}/2,\quad
z_{ijkl}=\varepsilon_{il}\varepsilon_{jk}/2 .
$$
Each tensor is invariant by the determinant identity. Each has four nonzero entries of absolute value $1/2$. Expansion gives $x+y+z=0$, hence the required inner products. In the stated orthonormal coordinates $y,z=(-1/2,\pm\sqrt3/2)$. If the compression is $\left(\begin{smallmatrix}a&r+iu\\r-iu&d\end{smallmatrix}\right)$, then $4b,4c=a+3d\mp2\sqrt3 r$. Thus $s=a+d$ and $\Delta=ad-r^2=\det B+u^2$ for compression $B$. In the real case $\Delta/s=el/(e+l)$ lies between $e/2$ and $e$.

For a top eigenpair $\lambda,v$ of $A$ with $\|v\|=1$, compress $A\ge\lambda vv^*$ onto each plane $P_j$. Then $\lambda\|P_jv\|^2\le l_j$. On the complement bound the corresponding quantity by its trace. Summing gives $\lambda+E\le1$, including for infinitely many planes by nonnegative summation. Purity is at most $\lambda$ and at most $\lambda^2+(1-\lambda)^2$. Use the first if $\lambda\le1/2$ and the second otherwise to get the lower bound. The upper bound follows from $\|PAP\|_{\rm HS}\le\|A\|_{\rm HS}$ and $\operatorname{Tr}PAP=1-E$. This keeps all cross terms within $P$. For complex compressions delete a smaller **real** eigenline of $\operatorname{Re}B$. Its expectation still equals the displayed $e$, so the same trace and upper bound hold. See [kernel checks and their scope](../work/2026-12-24/b03/checks.md).

For the probability test, $\Delta_j/s_j=q_j/2-(a_j^2+b_j^2+c_j^2)/q_j$. Moreover
$
D_*=E-\sum_{s_j>0} e_j^2/s_j\le E-E^2/S\le E(1-E).
$
Use weighted Cauchy–Schwarz and $S\le1$. This gives the factor two in the lower bound. It is sharp when a single real plane exhausts the trace.

## Limits

**CHECKED** two false shortcuts. A pure complex matrix with diagonal $1/2$ and upper right entry $i/2$ gives the same three weights as $I/2$. Also, summing over exterior labels before taking the smaller eigenvalue can produce a false lower bound even for real data. The state $(|0,0\rangle+|1,1\rangle)/\sqrt2$ is pure. At each fixed second label the compression has rank one, yet tracing out that label gives $I/2$. One may use coarse measurements for an upper cost by choosing the same real deleted direction in each corresponding copy, with its resulting retained loss. Do not count overlapping planes twice. This test concerns the second eigenvalue of a compression. The library's `singlet-products.md` instead treats products of pairing projectors.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, open and worth testing.** Take the [four rectangular transfer operators](label-purity-2026-12-24.md) one at a time. Use one vertex, fix all exterior spin and intertwiner labels, and select four fundamental legs with any other legs there trivial. Use orthonormal spin networks so insertion is isometric. Realness can be checked directly for a Wilson kernel built from real plaquette weights. In a real tensor convention, $\overline g=\varepsilon g\varepsilon^{-1}$ on every fundamental link. Simultaneous conjugation is a gauge transformation. Thus invariant network functions with real coefficients in tensor powers of the fundamental are real, and so are the matrix elements. Verify this convention and the transfer trace normalization before using the veto.

On the first axis take even a subset of the planes. The probability test rejects this box if $2400 S(1/2-H)>1$. More finely, any **partial** sum $E_0$ with $1600E_0(1-E_0)>1$ rules out the proposed $1/100$ box at that coupling. For an upper certificate, $4D_*+L_{\rm keep}\le1/1600$ on each axis suffices. Test retained purity with the comparison in the linked card, checking its sector hypothesis afresh. Equal weights $a=b=c$ cost half the trace of that plane in $E$. Fixed U(1) charges have no such intertwiner plane. This distinction alone gives no decay. No bound on the trace in these planes, on other spins or on retained correlations is supplied.
