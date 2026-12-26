---
name: A divergence trial for midpoint purity
does: Bound the loss of transfer purity by a signed derivative cost and the squared error of one divergence equation.
use_when: The log derivative of a genuine two-cut law is accessible but negative powers of crossed densities are not.
kind: decay-and-gaps
field: Transfer operators and information inequalities
status: conditional
checked: CHECKED here by hand for the finite analytic bound and in Lean for its algebra only, derived here from the cited methods
source: [Family 281, §4, divergence subtraction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Full-support-of-the-zero-temperature-Sherrington-Kirkpatrick-order-parameter-September-27-2026/main.pdf) and [Family 271, §3, comparison with a residual](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-first-lattice-correction-to-Blochs-law-October-5-2026/first-lattice-correction-bloch-law.pdf)
found: 2026-12-22
---

## Statement

CHECKED here. This is a deduction inspired by the two methods in the source field. Neither paper states this result. Let $R(x,y)>0$ be a smooth real symmetric integral kernel on a compact Riemannian manifold without boundary, with normalized volume and $\int R(x,y)^2\,dx\,dy=1$. Define $p=R^2$ pointwise, $r(y)=\int p(x,y)\,dx$, $q(x,y)=r(x)r(y)$ and $B=\operatorname{Tr}(R^4)$ with an **operator** power. For every smooth vector field $J(x,y)$ in the second variable, set
\[
 S=\nabla_y\log(p/q),\quad
 e^2=\int\frac{(p-q+\operatorname{div}_y J)^2}{p+q},\quad
 C=\int[J\cdot S]_+ .
\]
Then $1-B\le 2e^2+C$. If $e=0$ the bound improves to $C/2$. The positive part is taken pointwise.

## Why it works

CHECKED. Write $a=\sqrt p$, $b=\sqrt q$, $H=\int(a-b)^2$ and $t=(a-b)/(a+b)$. Since $(p+q)t^2\le(a-b)^2$ and $\nabla_y t=abS/(a+b)^2$, integration by parts gives
\[
 H=\int(p-q)t
 \le e\sqrt H+\int\frac{ab}{(a+b)^2}J\cdot S
 \le e\sqrt H+C/4.
\]
The unit vector $\sqrt r$ has Rayleigh quotient $\int ab=1-H/2$. The fourth spectral moment dominates its fourth power, so $1-B\le2H$. Absorb $2e\sqrt H\le e^2+H$. For $e=0$ skip absorption. The [Lean check](../work/openai/b10/Pairing.lean) covers scalar identities and budget arithmetic. The spectral and integration steps were hand checked.

## Limits

With an exact flux, $C$ is at least the symmetrized relative entropy, by testing the equation against $\log(p/q)$. Thus exact matching can waste effort on rare tails. With any trial, a test $f$ satisfying $|\int(p-q)f-\int J\cdot\nabla_y f|>e_*\sqrt{\int(p+q)f^2}$ rejects the proposed residual bound $e\le e_*$. This last test uses the full law even if $f$ uses a small set of coordinates.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, open. Use the normalized half-slab kernel on each of four successive rectangular doublings at even side. $e\le1/128$, $C\le1/2000$ on each would suffice. Try gradients of products of loop characters and test the first discarded family with the residual witness. [One SU(2) mode works](../coverage/openai.md). Independent copies defeat a fixed per-mode bound, and the circle example shows the identity itself has no nonabelian selectivity. No uniform Wilson estimate was obtained.

### A Wilson test using three loops

**CHECKED here, at finite volume.** On each of the two SU(2) rows take three edge-disjoint simple oriented loops with the same base vertex. On a three-dimensional spatial grid one can use the three plaquette corners $(+1,+2),(-2,+3),(-3,-1)$ in signed axis notation. Write their based holonomies as unit quaternions with imaginary parts $a,b,c\in\mathbb R^3$. Use the observable
\[
 h=(a\times b)\cdot c .
\]
A gauge change rotates all three vectors by the same proper rotation. Commuting holonomies give zero. Choose one link of each loop. Holding all other links fixed, the three holonomies are independent Haar **under the reference volume**. This is left and right invariance and inversion of Haar. In particular $h$ integrates to zero in any one of the three selected links.

Let $f_\alpha=h_\alpha(x)h_\alpha(y)$ for a finite collection of loop triples. Define $M_{\alpha\beta}=\int(p+q)f_\alpha f_\beta$ and
\[
 b_\alpha=\operatorname{Cov}_p(h_\alpha(x),h_\alpha(y))-
            \int J\cdot\nabla_y f_\alpha .
\]
Then
\[
 e^2\ \ge\ b^\mathsf{T}M^\dagger b .
\]
Here $M^\dagger$ is inverse on the range and zero on the kernel. Apply the residual witness to any linear combination. A null combination pairs to zero, so maximizing on the range proves the formula. For a given triple the flux term vanishes if $\operatorname{div}_y J$ is a sum of terms each independent of at least one selected $y$ link. Integrate by parts before averaging that link. Different terms may miss different links. This rejection test uses the actual Wilson covariance. There is no claim of independent Wilson holonomies. For $J=pF$ the hypothesis concerns the divergence of the **weighted** field, so locality of $F$ alone is insufficient.

### Exact test of the proposed budget

**CHECKED here on a model.** Use one such triple on each row and abbreviate $u=h(x),v=h(y)$. For $0<s<1$ set
\[
 m=E_{\rm Haar}v^2=3/32,\quad d=1+s^2m^2,\qquad
 R=(1+suv)/\sqrt d.
\]
Indeed, the six terms of the determinant are orthogonal and each has second moment $4^{-3}$ by spherical symmetry. The law of $v$ is symmetric and $|v|\le1$. The two nonzero eigenvalues are $1/\sqrt d$ and $sm/\sqrt d$, so $1-B=2s^2m^2/d^2$. The marginal is $r(y)=(1+s^2mv^2)/d$, and
\[
 p-q=2suv/d+s^2(u^2-m)(v^2-m)/d^2 .
\]
An omitted triple gives $b_1=2sm^2/d$ in the witness. Writing $m_4=E_{\rm Haar}v^4\le m$,
\[
 M_{11}=(m^2+s^2m_4^2)/d+(m+s^2m m_4)^2/d^2
 \le m^2(2+3s^2+s^4).
\]
At $s=1/10$, $e\ge2sm/(d\sqrt{2+3s^2+s^4})>1/128$. **The omitted triple fails the residual budget even though the exact purity passes.**

To retain it, use the round metric on the three selected unit quaternions. Let $\nabla_j$ act on selected link $j$ and $\nabla$ denote their product gradient. Define
\[
 D_3=v^2-|a\times b|^2/4,\quad
 D_2=|a\times b|^2/4-|a|^2/8,\quad
 D_1=|a|^2/8-m
\]
on the second row. These are successive orthogonal differences of conditional expectations under Haar. Average $c$ first, then $b$, then $a$. Each is a centered quadratic in its own link, so $\Delta_j D_j=-8D_j$. Also $\Delta v=-9v$. These identities follow from $\Delta_{S^3} x_i=-3x_i$ and $\Delta_{S^3}x_ix_j=2\delta_{ij}-8x_ix_j$ in ambient coordinates. The selected-link changes of variables to holonomies are isometries. Set
\[
 J=\frac{2su}{9d}\nabla v+
    \frac{s^2(u^2-m)}{8d^2}\sum_{j=1}^3\nabla_j D_j .
\]
The vector fields in the sum have different coordinate directions. Taking the divergence gives $q-p$, hence $e=0$. Integration by parts yields $\|\nabla v\|_2^2=9m$ and $\|\sum_j\nabla_j D_j\|_2^2=8(m_4-m^2)$. With unweighted Haar norms on both rows,
\[
 \|J\|_2\le 2sm/(3d)+s^2(m_4-m^2)/(\sqrt8\,d^2)
 \le sm(2/3+s/2).
\]
The score is $(2su/(1+suv)-2ms^2v/(1+ms^2v^2))\nabla v$ on these links. Thus its projected norm is at most $6sm((1-s)^{-1}+s)$ by independence under the norm's reference measure. Cauchy–Schwarz yields
\[
 C\le 6s^2m^2(2/3+s/2)((1-s)^{-1}+s)<1/2000
 \qquad(s=1/10).
\]
So the retained trial passes both tests. The [Lean file](../work/openai/b10/Triple.lean) checks the density and divergence algebra and cleared numerical comparisons. The Haar averages, differential identities and norm estimates were checked by hand. This example chooses its kernel. The Wilson kernel, all other channels and the sum of costs over a growing row remain open.
