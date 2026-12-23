---
name: A two-link test for loss of a subgroup angle under a tilt
does: Exhibit a large angle cosine for conditional coset redraws even when the Haar fixed-space count is small.
use_when: A proposed projection bound uses a Haar multiplicity ratio after a nonconstant weight is introduced.
kind: counterexample
field: Compact group probability
status: claimed
checked: CHECKED by Codex by hand. Lean checked the coordinate identities in work/Tilt.lean and the conditional numerical threshold in work/Threshold.lean. Integration, disintegration and the Hilbert space argument are not formalized.
source: [115 · neighbor angle](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000115-reversible-circuits-spectral-gap/tex/ring.tex#L49-L75) and [114 · orbit bound](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000114-t-wise-independence-linear-rounds/tex/angles.tex#L21-L23) motivate this independent counterexample. Neither states it.
found: 2026-12-22
---

## Statement

**ARGUED · new test in this scan.** On unit quaternions $x=(s,u)$ with real part $s$ and $u\in\mathbb R^3$, use $\mu_t(dx)\propto e^{ts}d\sigma(x)$ with Haar probability $\sigma$. For two independent $x,y\sim\mu_t$ let $Q$ average simultaneous conjugation of both variables by Haar $SU(2)$. Let $P_K$ be the **conditional expectation** on left $K$-orbits of $x$, keeping $y$ fixed. Here $K$ is a maximal torus $T$ or its normalizer $N(T)$. Let $J$ project onto the intersection of the ranges. Set $f(x,y)=u(x)\cdot u(y)$ and
$$
R_K(t)=\frac{\|(I-P_K)f\|^2}{\|f\|^2}.
$$
For $t\ge1$,
$$
\frac13\le R_T(t)\le R_{N(T)}(t)
\le\frac13+\frac{10}{3t}+5\pi e\, t^{5/2}e^{-(1-1/\sqrt2)t}.
$$
For $T$ alone omit the final exponential term. Thus both ratios converge to $1/3$ and
$$
\liminf_{t\to\infty}\|P_K Q-J\|^2\ge2/3 .
$$
At $t=0$ the squared norm for $N(T)$ is $1/5$ by [orbit-angle](orbit-angle.md), with the spin-two character of $x$ giving equality. The jump across $1/4$ defeats a uniform application of the two-neighbor square criterion.

## Why it works

**CHECKED by hand.** Conjugation rotates both imaginary parts together, so $Qf=f$. Jointly fixed functions are independent of $x$ since they are invariant under all conjugates of $K$ acting on the left of $x$, and these generate $SU(2)$. This invariance can be checked in Haar space since the finite-$t$ measures have bounded density and inverse density. Thus $Jf=0$ by centering of $u(x)$. Isotropy gives $\mathbb E u(y)u(y)^\top=(\mathbb E|u|^2/3)I$. It cancels from the quotient, reducing it to the normalized vector loss on $u(x)$ alone.

Take $T$ along the first imaginary axis. Write $u=(z,p,q)$, $w=(p,q)$, $r^2=s^2+z^2$. Left circle multiplication rotates the pairs $(s,z)$ and $(p,q)$ by the same angle. The conditional mean of $z$ is zero since its circle density in polar angle is proportional to $e^{tr\cos\theta}$. The lost $z$ component costs $\mathbb E z^2=\mathbb E|u|^2/3$, also for the coarser normalizer projection. To bound the loss above, approximate $u$ by the invariant vector
$$
v(x)=(0,sp+zq,sq-zp).
$$
Its squared norm is $r^2|w|^2$ and
$$
|u-v|^2=z^2+2(1-s)|w|^2-|w|^4.
$$
**CHECKED in Lean** the two rotation identities, invariance of $r^2$, the component exchange for $r^2$, and the norm and loss formulas. By angular symmetry the excess above $1/3$ is at most $\tfrac43\mathbb E[(1-s)|u|^2]/\mathbb E|u|^2$. In that ratio, $h=1-s$ has density proportional to $h^{3/2}(2-h)^{3/2}e^{-th}$ on $[0,2]$. Integrating the derivative of $h^{5/2}(2-h)^{3/2}e^{-th}$ gives $t\mathbb E_{\rm weighted} h\le5/2$.

The other component of $N(T)$ is $Tj$ where $j$ is the second quaternion unit. Left multiplication by $j$ interchanges $r^2$ and $1-r^2$. On each normalizer orbit take $v$ on the component having larger $r^2$. Equivalently use $v(x)$ when $r^2>1/2$, $v(jx)$ when $r^2<1/2$, and zero at equality. The result is constant on the whole orbit since $j$ normalizes $T$ and $j^2\in T$. Its norm is at most one. Changing trial therefore raises the squared loss by at most $4\,1_{\{s\le1/\sqrt2\}}$. For the normalized cost, its numerator before normalization is at most $4e^{t/\sqrt2}$. The denominator is
$$
\frac2\pi\int_{-1}^1 e^{ts}(1-s^2)^{3/2}ds
\ge \frac{4e^t}{5\pi e\,t^{5/2}}
$$
by integrating on $[1-1/t,1]$. This gives the claimed bound. Orthogonality finally gives $\|(P_KQ-J)f\|^2=(1-R_K(t))\|f\|^2$.

## Limits

The calculation needs independence conditional on a specified exterior. It makes no product assumption on the unconditioned two-link Wilson marginal. The bound applies to this particular pair of projections. It gives no upper bound on the physical mass gap. It is compatible with [a uniform one-link comparison](circle-redraw.md), which needs a strictly positive loss but no $3/4$ threshold.

## Tried on

- **CHECKED by hand · SU(2) Wilson lattice (2026-12-22), failed for this uniform angle.** Take a periodic four-dimensional box of side $D\ge3$ with normalized Haar links and weights $\exp(\beta\operatorname{Re}\operatorname{tr}U_p/2)$ up to constant factors. From one vertex take the two opposite collinear outgoing links $l,m$, using the inverse for the negative direction. No elementary plaquette contains both. Freeze all other links. For each $i=l,m$ sum the six oriented three-link return paths in the quaternion algebra to get $B_i$. The conditional density factors into $\prod_i\exp(\beta\operatorname{Re}(U_i B_i))$ times normalization. On $b_i=|B_i|>0$ set $X_i=U_i B_i/b_i$. Right invariance of Haar gives independent laws $\mu_{\beta b_i}$. The calculation above permits different tilts because the second link enters only by its isotropic second moment, which cancels.

  On each such exterior let $Q$ average simultaneous conjugation of the two aligned $X_i$, leaving the exterior fixed. Use the identity for $Q$ on degenerate exteriors. Let $P_K$ redraw the first link conditionally on its left coset, with everything else fixed. Right alignment respects this coset operation. These are orthogonal projections in the full Wilson $L^2$. Test on
  $$
  F=(b_l-5)_+(b_m-5)_+\,\operatorname{Im}X_l\cdot\operatorname{Im}X_m ,
  $$
  set to zero when either staple sum vanishes. This is a bounded local **gauge-invariant** scalar. Each return sum transforms at the two endpoints in the opposite order to its link, so both aligned products conjugate at the common vertex. The support has positive measure for every finite box and finite $\beta$ by continuity near the identity and strict positivity of the density. The conditional second moment of the dot product is positive there. No quantitative lower bound on support probability is needed for the quotient.

  The test is $Q$-fixed and orthogonal to every joint fixed function by the conditional argument. On its support $t=\beta b_l\ge5\beta$. The unconditional loss ratio is a weighted average of the conditional ones with weights proportional to conditional squared norm. Therefore $\|(P_KQ-J)F\|^2/\|F\|^2\to2/3$ as $\beta\to\infty$, uniformly in $D$. For example at $\beta\ge20$, $t\ge100$, the exponential remainder is at most $5\pi e\,100^{5/2}e^{-25}<1/100$ (the majorant decreases). Thus the squared ratio on this test exceeds $3/5$. **CHECKED in Lean** the last arithmetic implication for the loss and the rational inequality $100\cdot50\cdot10^5<(5/2)^{25}$ used with $e>5/2$. The exponential monotonicity and the integration step are hand arguments. This rules out the direct small-angle premise for these redraws. The operator $Q$ rotates the two aligned links with the exterior fixed. It is an auxiliary update. Neither $Q$ nor $P_K$ has been identified with physical time evolution, and a fixed-axis $P_K$ need not preserve the gauge-invariant subspace.
