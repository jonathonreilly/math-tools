---
name: Spin-dependent SU(2) contraction with separate endpoint data
does: Bound a crossed average using the larger of a uniform loss and a loss growing quadratically with dimension up to saturation.
use_when: Independent tilted link pairs occur in crossed order while each endpoint may read all variables on one side.
kind: decay-and-gaps
field: Compact group analysis and lattice gauge theory
status: conditional
checked: CHECKED by hand, including the operator comparison. Lean 4.33.1 checks the scalar recurrence bounds and loss arithmetic only.
source: https://arxiv.org/pdf/2612.39852v1 §3.2 Lemma 3.5 (filter only). Extension of LIBRARY staple-commutator, 2026-12-22. Group formulas in https://adebray.github.io/lecture_notes/m392c_RT_notes.pdf §§7,9–10.
found: 2026-12-26
---

## Statement

**CHECKED by hand, conditional on the laws below.** This extends the 2026-12-22 entry under its existing name. The new part is the dimension-dependent bound, used for the [all-spin sum](line-holonomy.md). PROVED in the source is a [polynomial localization](chebyshev-guard.md). The SU(2) application is developed here.

Use Haar probability on the unit quaternions, $x(g)=\mathrm{tr}(g)/2=\cos\theta$, $s(g)=1-x(g)^2$. Let $K\ge4$, $0\le\kappa\le K-4$ and
$$d\mu_\kappa=Z_\kappa^{-1} e^{-\kappa(1-x)}dg,\qquad B=(3\pi e/4)K^{3/2}.$$
Given any exterior, take independent $U_i,V_i$ with these laws, parameters possibly all different. For a unitary irreducible $\rho_d$ of dimension $d\ge2$ put
$$r=1-\frac1{75K^2},\qquad
r_d=\min\left(r,1-\frac{\min(d^2/K^2,1)}{283500},\frac B d\right).$$
For $m$ pairs in the specified order, $W=\prod_{i=1}^m[U_i,V_i]$, $[u,v]=uvu^{-1}v^{-1}$, and square-integrable vector functions of the designated lists,
$$|\mathbb E\langle a(U),\rho_d(W)b(V)\rangle|\le r_d^m\|a\|_2\|b\|_2.$$
One may interpose fixed unitaries or replace any pair by $V_i U_i$ with separately translated or inverted variables. For a direct sum of nontrivial representations use $r$ (unitaries between pairs may then mix summands). Without endpoint weights the original central commutator mean bound $(1-12/(5K^2))^m$ also holds.

For one central increment the corresponding new bound is
$$\|\mathbb E\rho_d(U)\|\le p_d=\min\left(1-\frac3{2K},1-\frac{\min(d^2/K,1)}{120},\frac{\sqrt B}d\right).$$

## Why it works

**1. CHECKED scalar filter.** CITED SU(2) representation theory. Write $a_j=\chi_j/j=\sin(j\theta)/(j\sin\theta)$ by continuity and $L_j=1-a_j^4$. The fourth power is the endpoint polynomial in Lemma 3.5. Since $\chi_j^2=\sum_{i=0}^{j-1}\chi_{2i+1}$ by summing the weights, orthogonality gives $\int a_j^4\,dg=j^{-3}$. We need
$$0\le L_j\le\min(1,2(j^2-1)s/3),\quad
1-|a_d|\ge\tfrac1{10}\min(1,d^2s)\quad(d\ge2). \tag{1}$$
Here is an algebraic check. Set $u_j=\sin^2(j\theta)$, $D_j=j^2s-u_j$ and $P_j=j^2(j^2-1)s^2$. With central second difference at $j$ we have $\Delta^2D_j=4s u_j$. The sequences
$$D_j,\qquad P_j-3D_j,\qquad 45D_j-P_j[15-2(j^2-4)s]$$
start at zero for $j=0,1$. Their second differences are respectively $4su_j$, $12sD_j$ and $60s(P_j-3D_j)$. Hence each is nonnegative in turn. Divide by $j^2s$ for $s>0$. The upper defect bound and $1-a_j^4\le2(1-a_j^2)$ give the first inequality. If $d^2s\le3/2$, the last bracket is at least 12 and $(d^2-1)s\ge3d^2s/4$. Thus $1-a_d^2\ge d^2s/5$. Otherwise $a_d^2\le1/(d^2s)<2/3$. At $s=0$ use the endpoint values directly.

**2. CHECKED mass away from the poles.** In the variable $t=1-x$ Haar has density $2\sqrt{t(2-t)}/\pi$. Integration on $[0,1/(1+\kappa)]$ gives $Z_\kappa\ge4(1+\kappa)^{-3/2}/(3\pi e)$. Thus the density is bounded by $B<7K^{3/2}$. If $g$ has any density at most $7K^{3/2}$ take $j=\lceil3\sqrt K\rceil$. Then $\mathbb E L_j\ge1-7/27\ge2/3$ and $L_j\le8Ks$. For density at most $21K^{3/2}$ take $j=\lceil4\sqrt K\rceil$, giving $\mathbb E L_j\ge1-21/64\ge2/3$ and $L_j\le14Ks$. For the first choice,
$\min(1,d^2s)\ge L_j\min(1,d^2/K)/8$. Schur's lemma and (1) give the $1/120$ term. Cauchy–Schwarz against the character gives $\sqrt B/d$.

**3. CHECKED commutator mean.** For independent central $h,y$, the squared transverse radius of their commutator is
$$s_* =4A(1-z^2)(1-A(1-z^2)),\quad A=s(h)s(y),$$
where the axis dot product $z$ is uniform on $[-1,1]$ independently of the radii. This follows by rotating the axis of $y$ through twice the angle of $h$. For the new estimate give $h$ the higher density cap in step 2 and $y$ the lower one. Put $f=L_{\lceil4\sqrt K\rceil}(h)$, $g=L_{\lceil3\sqrt K\rceil}(y)$ and $v=\min(1,d^2/K^2)$. Then
$$\min(1,d^2s_*)\ \ge\ 4z^2(1-z^2)fgv/112.$$
Indeed $fgv\le112 d^2 A$ and $4z^2(1-z^2)\le1$. Averaging and using (1), the loss from one in the norm of the commutator mean is at least
$$\frac{(8/15)(2/3)^2}{10\cdot112}\,v=v/4725. \tag{2}$$

For the earlier uniform estimates, grouping character phases in adjacent pairs and, for odd dimension, one triple gives $|a_d|\le1-s/2$ (pair mean magnitude $|x|$, triple $|1-4s/3|$). With $S(g)=\mathbb E s(g)$, integrating the derivative of $x(1-x^2)^{3/2}e^{\kappa x}$ gives $3=4S+\kappa\mathbb E[xs]$, so $S\ge3/K$ for a tilted increment. This proves the first term of $p_d$. Since $\mathbb E_z s_*=(40A-32A^2)/15\ge8A/15$, the mean loses at least $4S(h)S(y)/15$. For the original two tilts this gives $12/(5K^2)$.

**4. CHECKED crossed operator.** Let $T$ map functions of $v$ to functions of $u$ by integrating the matrix kernel $\rho_d([u,v])$. Left and right pointwise unitaries replace it by $\rho_d(vu^{-1})$, and inversion preserves the law. Work with $\rho_d(vu)$, where fixed translations can be moved outside by conjugating the central variables. At Haar the kernel of $TT^*$ is $\chi_d(uu'^{-1})I/d$, hence $1/d^2$ times an orthogonal projection by Schur orthogonality. Square-root density changes cost at most $B$ together, giving $B/d$.

At the tilted laws write $X(h)=\mathbb E_v\rho_d(vhv^{-1})$ and $H(u')=\mathbb E_u X(uu'^{-1})^*X(uu'^{-1})$. The kernel of $TT^*$ is $X(uu'^{-1})$. Minkowski followed by Cauchy–Schwarz gives $\|T\|^4\le\mathbb E_{u'}\|H(u')\|$ by bounding $\|TT^*b\|_2$ by $\mathbb E_{u'}\sqrt{\langle b(u'),H(u')b(u')\rangle}$. The norm must be taken **before** averaging over $u'$.

For each $u'$ the law of $uu'^{-1}$ dominates $b(u')\mu_{2\kappa}$ for $b=(Z_{2\kappa}/Z_\kappa)e^{-2\kappa(1-x(u'))}$. This follows from the squared triangle inequality on quaternions. Restrict the radial normalization integral to $0\le t\le2/c$ and substitute $ct$ to get $Z_{c\kappa}\ge c^{-3/2}Z_\kappa$ for $c\ge1$. Hence $\mathbb E b=Z_{2\kappa}Z_{3\kappa}/Z_\kappa^2\ge6^{-3/2}\ge1/15$.

Use $X^*X\le I$ on the remainder. On the common part expand with independent copies $v,w$. The average is central, with trace that of the commutator of $h^{-1}$ and $y=v^{-1}w$, for $h\sim\mu_{2\kappa}$. Its density is bounded by $7(2K)^{3/2}$ for $h$ and by $B$ for $y$ (convolution with a probability). Now (2) and $1-\|T\|^4\le4(1-\|T\|)$ yield $1/283500$. Alternatively $S(h)\ge3/(2K)$ and $S(y)=2S(v)-4S(v)^2/3\ge2/K$ by independent axes. This gives the old $r$. Integrate the last $V_i$ first, applying the bound with all unused variables as spectators. Repetition in reverse order keeps the unitaries in order and costs no dimension factor.

**CHECKED scope.** [Lean source](../work/Filter.lean) and [kernel log](../work/Filter-receipt.log) cover the three sequence comparisons under the sine-square recurrence, scalar consequences, angular inequality, guard multiplication and fourth-power arithmetic. The trigonometric identification, averaging, representation theory and operator arguments are hand arguments.

## Limits

For U(1) the commutator is identity. For SU(2) an invariant summand also survives. In the wrong order $uv$, the tests $a(u)=\rho(u)c,\ b(v)=\rho(v)^{-1}c$ give no loss. A test reading both lists can simply undo the matrix. The uniform estimate is better at low spins. The new loss helps when summing many dimensions.

The earlier radial obstruction persists. For an exterior plus radii measurable $G$ and exterior-only $b$, $\inf_b\|G-\rho(W)b\|_2^2\ge(1-(1-12/(5K^2))^m)\|G\|_2^2$ for the central commutator product. Project onto the image of exterior functions, averaging over axes first. At fixed radii the mean norm is at most $\prod_i(1-4A_i/15)$. Its mean square is at most its mean, bounded by the displayed exponential factor by independence. Apply Cauchy–Schwarz over radii. For general $G$ apply the distance triangle inequality to its conditional expectation given exterior and radii.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED for four-dimensional Wilson link pairs with no two selected links sharing a plaquette. Conditional on the rest, each link sees six fixed staples with sum $S$. Absorb $S/|S|$ by translation when nonzero, so $\kappa=\beta|S|\le6\beta$ and $K=4+6\beta$ works. ARGUED, worth testing only with separated endpoint data. First try to decompose the actual invariant insertion into products with total norm smaller than the inverse contraction. A matching character fails this test, as shown in [line-holonomy](line-holonomy.md).
