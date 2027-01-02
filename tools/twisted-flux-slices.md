---
name: A half-turn flux test for a Wilson trace
does: Rules out a near-pure trace by bounding a twisted partition function on convex slices of the lifted abelian plaquette angles.
use_when: A proposed proof of vacuum dominance uses only large-deviation or convexity arguments that also hold on the circle group.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex — angle lift, flux quantization, sections and transfer comparison by hand, finite purity bounds and arithmetic in Lean 4.36.0
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §2 (2.4) and Appendix B motivate the reflection question only. Derived here as a control for replicated-slab. Uses the classical Brunn–Minkowski inequality.
found: 2026-12-26
---

## Statement

ARGUED here. Use compact U(1) on the periodic four-dimensional cube of integer side $D\ge3$, independent Haar reference measure on links and one factor $\exp[-\beta(1-\cos\theta_f)]$ per geometric plaquette of oriented angle $\theta_f$. Call the partition function $Z$. Choose axes 0 and 1. In all $01$ plaquettes based at $x_0=x_1=D-1$ add $\pi$ to the angle. Call the result $Z_\pi$. For $\beta\ge4$, let $z=\exp(-\beta\pi^2/4)$. Then
$$
0<\frac{Z_\pi}{Z}\le
6D^4\inf_{0<b<1}\frac{e^{-b\beta/2}}{1-b}
+\frac{2z}{1-z}\left(1+\frac{2z}{1-z}\right)^5 .
$$
In particular $\beta\ge4\log(192D^4)$ implies $Z_\pi/Z\le1/8$. With positive Wilson transfer $T$ in direction 0, $Z=\operatorname{Tr}T^D$ and $p=\|T\|^D/Z$, this implies $p\le9/16$. Thus even the first rectangle has
$$2\log Z-\log\operatorname{Tr}T^{2D}\ \ge\ \log(16/9).$$
For $D\ge16$ the retained rank-one test in [replicated-slab](replicated-slab.md) fails on this family even though the deletion bound holds.

## Why it works

**CHECKED · remove angles outside a convex interval.** Use principal angles *after* twisting. A face with $|\theta_f|\ge\pi/3$ costs at least $\beta/2$. Bound its weight by $e^{-b\beta/2}$ times the weight with that coupling changed to $(1-b)\beta$. Even for this inhomogeneous integral one may remove the twist for an upper bound. Expand each factor in Fourier modes with nonnegative coefficients $e^{-c}I_{|k|}(c)$ for coupling $c$. The expansions converge absolutely. Link integrations keep just the integer configurations of zero boundary, and the twist supplies phases of modulus one. The triangle inequality proves the assertion. In the untwisted integral take a direction of this face as time. The one-link Fourier comparison in [replicated-slab](replicated-slab.md) bounds the modified transfer by $(1-b)^{-1}T$ in form order. Taking its trace against $T^{D-1}$ proves the first term by a union bound. This step divides by the **untwisted** $Z$ throughout.

**CHECKED · unwrap the remaining angles.** Write $d$ for oriented lattice coboundary. Take the real coordinate space with one coordinate for each geometric face, and $L=\operatorname{im}d$ from real links. Modulo $2\pi$, the pushed-forward Haar law of the plaquettes is Haar on the subtorus which is the image of $L$, translated by the prescribed twist array. This follows from translation invariance of the original Haar measure. Inside the principal cube it lifts to parallel affine copies of $L$ with the same constant density in their Euclidean volume, in either model. Indeed $L$ is spanned by integer vectors, and the quotient by $L\cap(2\pi\mathbb Z)^{6D^4}$ has a common fundamental volume. Count each distinct sheet once.

On the open cube $C=(-\pi/3,\pi/3)^{6D^4}$ the lifted angles are closed over the reals. The six signed angles around any cube add to a multiple of $2\pi$ by cancellation of links and closure of the twist. Their absolute sum is strictly less than $2\pi$. Thus $\theta=\ell+h$ with $\ell\in L$ and $h$ constant in each of the six orientations, perpendicular to $L$. To see this, Fourier transform the periodic coordinate directions. At nonzero frequency the symbol of $d$ is exterior multiplication by a nonzero vector of forward differences. Contract by a dual vector pairing to 1 to see that every closed mode there is exact. The zero mode gives $h$. Plane sums telescope on $L$. Consequently
$$D^2 h_{\mu\nu}=\phi_{\mu\nu}+2\pi n_{\mu\nu},\quad
n_{\mu\nu}\in\mathbb Z,\qquad
\phi_{01}=\pi,\quad \phi_{\mu\nu}=0\ \text{otherwise}.$$
There is at most one sheet per such $h$. In the untwisted integral the whole section $L\cap C$ occurs. The scaling special to four dimensions is
$\|h\|^2=D^4\sum h_{\mu\nu}^2=\sum(\phi_{\mu\nu}+2\pi n_{\mu\nu})^2$.

**CHECKED · compare sections without a volume cost.** On $C$ the Hessian of $V=\beta\sum_f(1-\cos\theta_f)$ is at least $(\beta/2)I$. If $\Pi$ is projection onto constant fields, the function
$$W(\theta)=\mathbf1_C\exp(-V(\theta)+\beta\|\Pi\theta\|^2/4)$$
has convex centrally symmetric positive superlevel sets. For each such set the sections parallel to $L$ at $h$ and $-h$ have equal volume. Their midpoint set lies in the central section, whose volume is at least as large by CITED Brunn–Minkowski in $L$. Integrate over levels. Restoring the exponential factor bounds each good twisted sheet by $e^{-\beta\|h\|^2/4}$ times the good zero sheet. For the shifted coordinate sum the odd squares, bounded by $2\sum_{j\ge1}z^j$. For each unshifted coordinate include 1 and bound the nonzero even squares the same way. This gives the second term. At the displayed threshold use $b=1/2$ for the first term, giving $1/16$. For the second, $z<1/256$ by $\pi>3$ and $e>5/2$, so it is at most $(1/100)(11/10)^5<1/16$.

**CHECKED · spectral test.** Flip the sign of the spatial links crossing the 1-cut on one boundary slice. This unitary involution $J$ commutes with $T$ because a simultaneous flip at both ends preserves every plaquette. Gluing with just one end flipped produces precisely the stated twist, so $Z_\pi/Z=\operatorname{Tr}(JT^D)/Z$. There is an even top eigenvector. The transfer has nonnegative kernel, so replacing a maximizing eigenfunction by its modulus also maximizes the Rayleigh quotient. Adding its flip gives a nonzero even maximizer. Thus $Z_\pi/Z\ge2p-1$. For the normalized powers $p_i=\lambda_i^D/Z$, purity satisfies $p^2\le\sum_i p_i^2\le p$. This proves the defect lower bound. In contrast, the retained test would give $p\ge3000/3001$.

[Flux.lean](../work/2026-12-23/b01/Flux.lean) checks the finite-list purity inequalities, involution arithmetic and rational thresholds. Partial sums or the pointwise bound $p_i^2\le p p_i$ give the infinite version. The harmonic analysis, geometry and trace representation are hand arguments.

## Limits

This is a sufficient high-$\beta$ regime with $\beta$ growing at least logarithmically in $D$. It proves no assertion about a fixed coupling in infinite volume or about the SU(2) construction's particular trajectory. The first term can become useless when there are many local defects. The proof needs neither independent plaquettes nor a Gaussian approximation. A center twist detects odd sectors only. Having all twist ratios near 1 still allows many neutral excitations.

## Tried on

- **Yang–Mills (2026-12-26) · CHECKED necessary condition, ARGUED application.** For SU(2) replace the twist by multiplication by $-I$ on the same faces. The spectral test remains valid. If the cubic defect is at most $1/100$, the first rectangle has defect at most $1/800$ since its weight is 8 and the other three defects are nonnegative. Hence $p\ge e^{-1/800}\ge799/800$ and **every** such single twist has ratio at least $399/400$. A certified smaller ratio at a proposed box kills that box as a witness. On the abelian family above the test fails outright.
- **CHECKED point of separation.** Put holonomy $A=\mathrm{diag}(i,-i)$ on all 0-links crossing the 0-cut and $B=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ on all 1-links crossing the 1-cut, and identity elsewhere. Since $AB=-BA$, the only nonidentity plaquettes are $-I$ on precisely the twisted sheet. The twisted action is zero. Thus the abelian argument forcing an angular energy cost for every small-field configuration cannot transfer. A flat configuration by itself gives no lower bound on its integrated weight and supplies no neutral-sector estimate.
