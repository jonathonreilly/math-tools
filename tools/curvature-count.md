---
name: Counting low modes by trace-free curvature
does: Bound a whole low-energy space by a matrix potential’s squared Hilbert–Schmidt integral with no extra rank factor.
use_when: A positive scalar curvature term can absorb bounded geometry and the actual error is small only in matrix trace.
kind: bound
field: Geometric analysis and spectral theory
status: proved
checked: Codex checked the spectral split, optimized its constant, and checked the ellipticity and trace losses on harmonic forms.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Prescribed-large-volume-charges-on-threefolds-with-trivial-canonical-bundle-September-24-2026/paper.pdf §5, matrix spectral estimate and surface first cohomology
found: 2026-12-26
---

## Statement

**PROVED.** On a smooth compact Kähler surface $S$ in a compact smooth family with uniform induced metrics, take any Hermitian bundle with metric connection, $L=\nabla^*\nabla+1$ and bounded measurable selfadjoint $P\ge0$ acting fibrewise. Let $U$ be a finite-dimensional subspace of the form domain with $\langle Lu,u\rangle\le\langle Pu,u\rangle$ on **every** vector. If $\|e^{-sL}(x,x)\|_{\rm op}\le C_H s^{-2}$ for all $s>0$, then
\[
 \dim U\le16 C_H\int_S\operatorname{tr}(P^2).
\]
A scalar Nash inequality and heat domination for metric connections supply $C_H$ uniform in rank and connection. **CHECKED.** The same proof works on finite weighted sets for positive definite $L$ with this diagonal heat bound, with kernel and integral both relative to the same measure.

**PROVED application.** Fix a smooth complex projective threefold, very ample $H$, rational divisor class $B_0$, and compact smooth families of surfaces in $|H|$ with induced Kähler metric of class $H$. Set $h=H^3$, restrict divisors to each surface, take $|b|\le1$, $T=B_0+(b-A)H$. For any real $M$, choose $A\ge A_0(M)$ sufficiently large for the fixed geometry, then a finite set $I\subset\mathbb Z_{\le M}$. For a sheaf filtered by slope-stable torsion-free factors $G_i$ of ranks $r_i>0$ one has, for $t\in I$,
\[
 h^1(S,G(tH))\le C_{A,I}\sum_i r_i
 \left(\|c_1(G_i)/r_i-T\|^2+
 \frac{c_1(G_i)^2-2r_i\operatorname{ch}_2(G_i)}{h r_i^2}\right).
\]
Use $\|D\|^2=2(HD/h)^2-D^2/h$. The implicit constant does not depend on the collection, ranks or $b$.

## Why it works

**CHECKED.** Min–max on $L^{1/2}U$ gives at least $\dim U$ eigenvalues $\ge1$ of $L^{-1/2}PL^{-1/2}$. Exchange the factors. The new operator equals $B^*B$ for $Bv(s)=e^{-sL/2}P^{1/2}v$. Insert the spectral projections of $sP$ **before** heat flow. The part with $sP\le\eta$ has squared operator norm at most $\eta$ by contraction and $\int_0^{\eta/p}p\,ds=\eta$ for $p>0$. The other part has squared Hilbert–Schmidt norm at most $C_H\eta^{-1}\int\operatorname{tr}P^2$ by composition and $\int_{\eta/p}^\infty p s^{-2}ds=p^2/\eta$. Each orthonormal high singular vector costs at least $(1-\sqrt\eta)^2$ in the latter sum. The product $\eta(1-\sqrt\eta)^2$ is maximal at $\eta=1/4$. Commutation of $L$ and $P$ was never used.

**PROVED application mechanism.** For distance to $T$ below one pass to the double dual. Its punctual quotient has length at most the discriminant divided by twice the rank. On harmonic dual $(2,1)$ forms the scalar Nakano term is $\ge\lambda I$ for $A$ large. Retain an $\epsilon$ fraction of the nonnegative other Laplacian. Weitzenböck bounds it below by the connection form minus $C_2 I$ plus a trace-free-curvature contraction $R$. Taking $0<\epsilon\le\min(1,\lambda/(C_2+1))$ leaves $L$ with $P=\epsilon^{-1}|K|+|R|$, where $K$ is the other trace-free contraction. Its trace square is bounded by a dimensional constant times $(1+\epsilon^{-2})|F_0|_{\rm HS}^2$. Chern–Weil bounds the latter integral by the discriminant divided by rank. For distance at least one the squared distance already pays for rank, so use sections, duality and Riemann–Roch.

## Limits

**CITED.** Hermitian–Einstein existence and the curvature identities enter the application. I did not reprove these. Replacing the potential by $\|P\|_{\rm op}I$ loses the entire advantage for rank-one errors. A diagonal heat bound only for short times needs an additional tail estimate.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED, failed for an all-energy fixed-rank linear-growth comparison.** Three independent winding loops already produce too many states. **ARGUED, open for a truncated comparison.** Map the entire antisymmetric low band of two copies into sections on a physical four-torus. Check kernel, scalar coercivity and traced potential cost before counting. A Cartan test with commuting holonomies must obstruct the proposed coercivity mechanism. See [exterior-count](exterior-count.md) for a sufficient test and [coverage](../coverage.md) for the obstruction.
