---
name: Center-flip affinities rule out low-degree Wilson amplitudes
does: Bound the mass outside a narrow band of Fourier degrees by single-plaquette energy on the actual Wilson law.
use_when: A proposed proof truncates a square-root Gibbs density in the signs of link representatives.
kind: counterexample
field: Harmonic analysis and lattice gauge theory
status: claimed
checked: CHECKED by hand on the full torus. Lean checks the integer weighted sign-count inequality.
source: Local test inspired by https://arxiv.org/pdf/2612.36291v1 pp. 21–23 on Walsh degree. The Wilson deduction is separate.
found: 2026-12-28
---

## Statement

**CHECKED by hand.** On a periodic four-dimensional cube of integer side $D\ge3$ use normalized SU(2) Haar link measure $dU$. Let
$$S(U)=\sum_p(1-\tfrac12\operatorname{Re}\operatorname{tr}U_p),\qquad
F(U)=Z^{-1/2}e^{-\beta S(U)/2},\qquad e_\beta=E_{F^2}(1-\tfrac12\operatorname{Re}\operatorname{tr}U_p)$$
for $\beta>0$. The mean is common to all geometric plaquettes. Fix any $m\ge1$ distinct geometric links before sampling, with one orientation each. For $J\subseteq[m]$ let $T_J$ flip the selected links in $J$ by the central element $-1$ and act on functions by pullback. Set
$$F_A=2^{-m}\sum_{J\subseteq[m]}(-1)^{|A\cap J|}T_J F,\qquad p_A=\|F_A\|_2^2.$$
Then $\sum_A p_A=1$ and for every $\delta>0$,
$$\sum_{\left||A|/m-1/2\right|\ge\delta}p_A
\le\frac{m^{-1}+2(1-1/m)\sqrt{e_\beta}}{4\delta^2}.$$
Here $e_\beta\to0$ uniformly in $D$ as $\beta\to\infty$. In particular, projection to degree at most $(1/2-\delta)m$ loses asymptotically all squared norm as $m,\beta\to\infty$. Coefficients may depend arbitrarily on all variables invariant under the selected flips. The selected links need not be separated.

## Why it works

**CHECKED.** The commuting Haar-preserving involutions have orthogonal sign projections $F_A$ by finite character orthogonality. Thus for $A$ drawn with probabilities $p_A$,
$$E(-1)^{|A\cap J|}=\langle F,T_J F\rangle.$$
This is the affinity between the Wilson law and its flip. If $J$ has one or two links, some plaquette changes sign. For different orientations choose a plane through the first link avoiding the second orientation. For parallel links the two plaquettes on opposite sides of the first link in one such plane have distinct other parallel edges since $D\ge3$. At least one excludes the second link.

Take the event that this plaquette's normalized real trace is positive. Under the original law its complement has probability at most $e_\beta$, and under the flipped law the event itself has probability at most $e_\beta$. Splitting the affinity there and applying Cauchy–Schwarz gives at most $2\sqrt{e_\beta}$. Consequently the second moment of $m-2|A|$ is at most $m+2m(m-1)\sqrt{e_\beta}$. Markov's inequality gives the claim. No independence of plaquettes or of the spectral signs is required.

For completeness, write $V=D^4$ and let $b(r)>0$ be Haar mass in a quaternion chord ball of radius $r>0$ around one. Restricting all $4V$ links to this ball costs a factor $b(r)^{4V}$ and puts each plaquette at chord distance at most $4r$, hence action at most $8r^2$ per face. Concavity of $-\log Z$ in $\beta$ follows by differentiation, with second derivative minus the action variance. Its derivative at $\beta$ is at most its secant from zero. Therefore
$$ e_\beta\le8r^2+\frac{2}{3\beta}\log(1/b(r)). $$
First send $\beta$ to infinity and then $r$ to zero. This last estimate also appears in the library's central-trace-tail entry.

## Limits

**CHECKED scope.** [CenterCount.lean](../work/2026-12-23/b10/CenterCount.lean) verifies the sign-square expansion and weighted tail inequality for finite lists with nonnegative integer weights and integer threshold. The probability statement follows by the displayed hand argument. Haar analysis and limits are not formalized. Distinct *oriented copies of the same link* would invalidate the pair test. General sets of flips can preserve every plaquette, so no joint uniformity claim follows. For example a star of center gauge flips preserves the action.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · The low-degree premise in a direct application of record-fourier to the unblocked amplitude fails even in integrated squared norm. The same obstruction holds for U(1) using its order-two element. This result does not bound a relative amplitude after bulk cancellation, a projection chosen after inspecting the configuration, or the pressure difference itself. A proposed repair should specify the reference law and recompute the flip affinity for the residual.
