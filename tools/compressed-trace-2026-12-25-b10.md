---
name: Thermal trace bound from a compressed gap
does: Control the full excited trace by a compressed gap and a discarded periodic probability, with an improved two-set test for the gap.
use_when: Worst-case kernel bounds fail on an exceptional set but periodic one-slice and two-slice probabilities are accessible.
kind: decay-and-gaps
field: Spectral theory and statistical mechanics
status: conditional
checked: Codex by hand, compression, tangent estimate, nodal thresholds and three-cell example, Lean kernel for the new scalar implications and numerical comparisons
source: Library compressed-trace (2026-12-22), Statement and Why it works, inspired by https://hexagonmath.org/pdf/2612.05918v1#page=15 and https://hexagonmath.org/pdf/2612.05921v1, App. G Lemma 3. New argument prompted by https://arxiv.org/pdf/2612.40727v1, Lemma 3.12 and Prop. 6.1, pp. 23–24 and 55–56
found: 2026-12-26
---

## Statement

CITED from the earlier library entry, rederived below. Let A be a nonzero positive semidefinite trace-class operator on a separable Hilbert space, K=A/‖A‖, P an orthogonal projection, Q=I−P, m=n+1 with n a nonnegative integer. List eigenvalues with multiplicities and pad with zeros. Define
$$S=\operatorname{Tr}K,\quad V=\operatorname{Tr}K^2,\quad B=S^2/V,\quad M_j=\operatorname{Tr}K^j-1,\quad
p=\operatorname{Tr}(QK^m)/\operatorname{Tr}K^m.$$
Suppose $\lambda_2(PKP)\le q<r<1$ with $q>0$ and put $\delta=1-q/r$. For any ε>0,
$$r^n(B-1)\le\varepsilon,\quad p\le\delta\varepsilon/(1+\varepsilon)
\quad\Longrightarrow\quad M_m\le\varepsilon.$$
An upper bound relative to ‖PAP‖ suffices. One may increase a zero bound slightly. No simplicity or invariance of P is required. If P=I one can use $M_m\le q^n(B-1)$ directly.

**ARGUED extension, checked by hand.** The following improves the periodic contact test in the 2026-12-22 entry. The source papers do not assert it. Assume additionally that A has a continuous strictly positive symmetric real kernel on a compact metric probability space with full support, P multiplies by the indicator of U of positive measure, and put $d(y)=K(y,y)$. Use the positive kernel diagonal identities
$$\int d=S,\qquad K(y,z)^2\le d(y)d(z),\qquad \int K(y,z)^2\,dz\le d(y).$$
These follow from the positive spectral expansion and $K^2\le K$, or can be taken as hypotheses. All integrals use the reference probability. Define
$$\mu(E)=\int_E d/S,\qquad
\nu(E,F)=\int_{E\times F}K(y,z)^2\,dy\,dz\,/V.$$
These probabilities are unchanged on using A without normalization. Given $B\le b$ and $R\ge\sqrt B$, require $\nu(E,F)\ge h>0$ for disjoint measurable $E,F\subset U$ with $\mu(E),\mu(F)\ge1/(4b)$. Then one may take
$$q=\max\left\{\frac78,\ 1-\frac{8h}{3R}\right\}.$$
With $R=\sqrt b$ this is at least as strong as the earlier $q=1-h/(8b)$ for $h\le1$. A refinement for symmetry is available. If a finite elementary abelian 2-group preserves the measure and U and commutes with K, it suffices to check pairs each of whose members is invariant, and pairs permuted transitively as a pair by the group. All conditions on sets are modulo null sets.

## Why it works

**CHECKED. The new step.** Let $x=\lambda_2(PKP)\ge7/8$. Work on U. A top eigenvector can be chosen strictly positive there by replacing it by its absolute value and applying the kernel. A sign change would give a strict Rayleigh gain, so the top is simple. Choose a real second eigenfunction, in a single sign character if applicable by simultaneous diagonalization. Write it as $u f-v g$ for disjoint nonnegative unit vectors f,g and u,v>0. Extend by zero outside U. With $a=\langle f,Kf\rangle$, $a'=\langle g,Kg\rangle$, $c=\langle f,Kg\rangle$, one has
$$(a-x)u=cv,\qquad (a'-x)v=cu,\qquad a+a'+2c\le2.$$
The last inequality tests f+g against K≤I. Adding after division and using $u/v+v/u\ge2$ gives $x+2c\le1$.

On the support of f the eigen-equation gives $xf\le Kf$ pointwise. Cauchy–Schwarz on the kernel row gives **$x^2 f^2\le d$**. The same holds for g. Let $p_f=\mu(f>0)$ and $t_f=\sqrt{2/(3p_f)}$. Keep
$$E=\{f\ge t_f\sqrt{d/S}\},\qquad F=\{g\ge t_g\sqrt{d/S}\}$$
using the analogous definitions for g. The discarded squared f-norm is at most $t_f^2p_f=2/3$. Thus
$$\int_E d\ge x^2/3\ge49/192>1/4,\quad \mu(E)\ge1/(4b),$$
since $S\le B$ by $V\le S$. Likewise for F. In a trivial character both sets are invariant. In a nontrivial character the signs are exchanged, u=v, the two support masses agree, and the sets are exchanged. This explains the restricted tests.

The two thresholds adapt to the **support masses**. As $p_f+p_g\le1$, $t_f t_g\ge4/3$. Since $K\sqrt{d(y)d(z)}\ge K^2$ pointwise (here the square denotes the squared kernel value),
$$c\ge\frac{t_f t_g}{S}\int_{E\times F}K(y,z)^2\,dy\,dz
\ge \frac43\frac VS h\ge\frac{4h}{3R}.$$
Here $V/S=\sqrt{V/B}\ge1/R$ by $V\ge1$. Use $x+2c\le1$. The alternative $x<7/8$ needs no test. This proof also allows a variable threshold with discarded norm squared θ in (0,1), provided the cutoff $x_0<1$ obeys $x_0^2(1-\theta)\ge1/4$. The resulting bound is $\max(x_0,1-4\theta h/R)$.

**CHECKED. Paying for the discarded part.** Write $Kv_i=x_i v_i$ with $x_0=1$ (now indexing eigenvalues starting at zero). The nonzero spectra of $K^{1/2}PK^{1/2}$ and PKP agree by factoring the two products. Hence $K^{1/2}PK^{1/2}\le qI+(1-q)J$ with J an orthogonal projection of rank at most one. Set $c_i=\|Qv_i\|^2$, $z_i=\|Jv_i\|^2$. Then
$$x_i(1-c_i)\le q+(1-q)z_i,\qquad (1-q)\sum_{i>0} z_i\le (1-q)(1-z_0)\le c_0.$$
Thus the vacuum pays for every remaining overlap. Separating $x_i\le r$ from $x_i>r$ gives the rough bound $\delta M_m\le\delta r^n M_1+p(1+M_m)$, also for q=0.

For the sharper version put $w=q/r$. The tangent to the nth power at x gives $x^m\le r^n x+n x^n(x-r)$, including n=0. Multiply by w, use $w(x-r)=x-q-\delta x$ and sum over $i>0$. The diagonal inequality bounds $x_i^n(x_i-q)$ by $c_i x_i^m+(1-q)z_i$. Hence
$$w(M_m-r^n M_1)\le n\big[p(1+M_m)-\delta M_m\big].$$
The positive terms are summable, using the immediate $n=0$ case separately. Since $M_1\le B-1$, a value $M_m>\varepsilon$ contradicts the two tests.

## Limits

CHECKED. A large-set condition for a different sampler gives no such inequality without comparison. μ is generally different from the marginals of ν. Even a rare equilibrium state can carry a slow mode. On two states with stationary weights (1−s,s) take $K=(1-e)I+e\Pi$ with Π averaging and 0<s,e<1. Retain only the first state. Then $M_m=(1-e)^m$ and $p=[s+(1-s)(1-e)^m]/(1+(1-e)^m)$. They approach 1 and 1/2 as s,e decrease to zero. The periodic cost sees the problem. In the multiplication case $K^m\le K$ gives the cruder $p\le b\mu(U^c)$.

CHECKED. With the unrestricted test and nonatomic μ, $k=\lfloor4b\mu(U)\rfloor\ge2$ disjoint sets of mass 1/(4b) force $h\le1/[k(k-1)]$ by summing ordered pairs. For b=2 and full U the ceiling is 1/56. At that ceiling take R=3/2, $r=(1+q)/2=62/63$. The calibration $3000r^n\le1$ first passes at n=501. This is an optimistic numerical floor for these parameter choices. Attainment of the contact ceiling is not assumed.

**CHECKED example with attainable h.** Take three disjoint compact intervals of equal probability with uniform conditional measures. Use kernel $K(y,z)=3/4+(3/4)\mathbf1_{\text{same interval}}$ and full U. The nonzero spectrum is $1,1/4,1/4$, so S=3/2, V=9/8, B=2. The diagonal law is uniform and the two-point density is at least 1/2. The exact contact at mass 1/8 is 1/128, attained in different intervals. With R=3/2 the new q is 71/72 and r=143/144. At n=1200 even r passes the 1/3000 test. The earlier q=2047/2048 fails that test even without slack. The exact trace is much smaller than either upper estimate.

[Lean source](../work/Contact.lean) and [kernel output](../work/contact.log) verify the scalar sign-mass, threshold, nodal and gap inequalities and integer power comparisons. The integral arguments, operator reduction and transfer application were checked by hand. This file replaces the earlier entry locally. Its existing external certificates were not rerun.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open. Take $A=T^t$, $D=mt$, in each of the four rectangular transfers in [the sector test](trace-tent-sweep.md). For multiplication by a gauge-invariant cut, μ is the time-t periodic slice law, ν the time-2t law of two slices t apart, p the time-D probability of the excluded set. The spatial sides stay fixed in each comparison. Unlike a ground-state conductance premise, these inputs are all periodic. Test first whether a center-flipped pair has contact below the proposed h, then test two invariant sets. The packing obstruction remains for nonatomic invariant quotients. With $r=(1+q)/2$ require $3000r^n(b-1)\le1$ and $3001p\le1-q/r$ in every shape. No uniform estimate on b, h or p is supplied here. The same implication applies to abelian kernels.
