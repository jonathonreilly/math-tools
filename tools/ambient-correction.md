---
name: Correct the ambient charge before restricting it
does: Produces an exact large-volume stability charge on a threefold while retaining all its numerical directions.
use_when: A sector of polarizations must share a threshold and the natural embedding introduces characteristic-class errors.
kind: construction
field: Derived categories of threefolds
status: proved
checked: Codex checked numerical injectivity, both Todd factors, scaled perturbation, weighted section signs and boundary convention.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Prescribed-large-volume-charges-on-threefolds-with-trivial-canonical-bundle-September-24-2026/paper.pdf §2, numerical embedding through charge deformation and restriction, §3 on identifying the heart
found: 2026-12-26
---

## Statement

**PROVED.** For a smooth connected projective complex threefold $X$ with $K_X\simeq\mathcal O_X$, any real numerical divisor $B_*$ and real ample $H_*$, there are open neighborhoods of both and $T>0$ such that for every $B,H$ in them and $t\ge T$ both
\[
 -\int_X e^{-B-itH}\operatorname{ch}(E)\Theta,\qquad
 \Theta=1\ \text{or}\ 1+c_2(X)/24
\]
are charges of locally finite geometric Bridgeland stability conditions with support on the full Euler numerical lattice. Point sheaves are stable of phase 1. For $\Theta=1$ the heart is obtained by tilting at zero first for $H^2\operatorname{ch}_1^B/(H^3r)$ and then for
\[
 \frac{tH\operatorname{ch}_2^B-t^3H^3r/6}{t^2H^2\operatorname{ch}_1^B}.
\]
At each tilt assign infinity at zero denominator, keep positive factors and shift the nonpositive ones by $[1]$. The second charge has the heart induced from the ambient slicing.

## Why it works

**CHECKED.** Enclose the ray $H_*$ in a rational ample simplex. Scale its vertices to very ample $L_h$ giving a divisor basis and $H_*=\sum s_h L_h$, $s_h>0$. Embed into $Y=\prod\mathbb P^{d_h}$ by them, with hyperplanes $\xi_h$. Multiplication by a rational ample class pairs divisors nondegenerately by Hodge index, so divisor products also span curve classes. Thus restrictions of ambient characters span the numerical group and Euler adjunction makes $i_*$ injective. Lift $c_2(X)$ numerically to a quadratic $\delta(\xi)$. In the ambient exponential charge with coefficients of $B,H$ in this basis insert
\[
 \gamma=\operatorname{td}(Y)(1-\delta/m),\qquad m=12\text{ or }24
\]
respectively. Riemann–Roch leaves $(1+c_2/12)(1-c_2/m)=\Theta$ through degree three, exactly.

**PROVED.** Start from the uncorrected ambient charge $U_t$ with reference coefficients $s_h$, zero real twist. In [scaled coordinates](omitted-factor.md) $(M_tu)_{\mathbf j}=u_{\mathbf j}\prod_h(ts_h)^{d_h-j_h}$, the support constant $D$ is independent of $t$. For bounded $B$ and $H=\sum\ell_hL_h$ with $|\ell_h/s_h-1|<\eta$, the corrected charge differs in those coordinates by at most $C_1\eta+C_2/t$. A codimension-$d$ correction loses $d$ powers of $t$. Choose $\eta$ then $T$ so $D(C_1\eta+C_2/T)<\sin(\pi\epsilon)$, $0<\epsilon<1/8$. Then $D^2|U_t|^2-\|M_t\cdot\|^2$ stays negative on every nonzero kernel vector along the segment. **CITED.** The support deformation theorem bounds the phase displacement by $\epsilon$.

**PROVED.** Truncate a resolution of $i_*\mathcal O_X$ by line bundles after $N>\dim Y+1$ terms. Include also the cones for sections of each $L_h$, forming cones **before** truncation. All twists belong to one finite list. The reference phase displacement for twist $\mathbf e$ is at most $\sum d_h|e_h|/(\pi t s_h)$. Even after adding $2\epsilon$ it is below one for large $t$, paid for by the shifts of the resolution terms. A primitive point class semistable on a full open set of charges is stable, since a proper stable factor cannot be proportional and its phase could be perturbed above the point. **CITED.** Finite-map restriction then gives the slicing by testing pushforward. Injectivity transfers support.

**CHECKED.** On a smooth $L_h$ section the ordinary charge has surface imaginary part with twist $B+L_h/2$ from $(1-e^{-L_h})/L_h$. Restrict both $E$ and $E(L_h)$, and sum the resulting inequalities with positive $\ell_h$. For an object of the constructed heart the extreme slopes $H^2(c_1/r-B)$ of the bottom and top sheaves in degrees $-2,0$ are respectively $\le-c$ and $>c$, $c=\sum\ell_h HL_h^2/2$. This puts the first tilt in phases $(-1,1]$. For a phase-one object of that tilt, avoid its punctual top sheaf with the sections. A remaining negative sheaf would have weighted slope at least $c$ despite nonpositive slope. Hence only points and their extensions occur at that boundary. Positive-denominator slope zero goes on the shifted side.

## Limits

The numerical spanning step uses dimension three. Full support holds per stability condition, with a common sector threshold. The argument gives only the ordinary sign coefficient $t^2/2$, whereas [wall-defect](wall-defect.md) yields $t^2/18$ on its own parameter range. I did not independently verify the cited geometricity or finite-map criteria.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A correction fixed before restriction would have to preserve every relevant numerical direction. An embedding losing even one winding sector fails this test. There is no analogous finite spanning theorem here.
