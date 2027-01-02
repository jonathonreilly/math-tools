---
name: Identical finite observation laws with different transfer gaps
does: Construct positive reversible kernels with a common stationary law and identical sign histories but sharply different fourth-trace ratios.
use_when: A gap argument replaces a trace by finitely many observations of one channel.
kind: counterexample
field: Spectral theory and Markov chains
status: conditional
checked: CHECKED by hand, by rational state summation and in part by Lean. Applies to finite reversible models. Physical realization open.
source: https://arxiv.org/pdf/2612.37196v1 Prop. 2(c), p. 8 and App. B motivate the weak component. The extremal pair and path construction are my derivation. Related LIBRARY lobatto-noise.md.
found: 2026-12-28
---

## Statement

**CHECKED by hand.** Given $m\ge1$ integer and $0<a<b<z<1$, there are two strictly positive stochastic matrices $T_0,T_1$ on the **same** finite state space, self-adjoint and positive definite on $L^2$ of the same stationary probability. The constants give the simple eigenvalue one. The largest eigenvalues on their orthogonal complement are respectively $b,z$. A single common fair sign $f$ has identical joint laws $(f_0,\ldots,f_m)$ in stationarity for the two chains. This holds even when the refresh indicators defined below are also observed. The slow eigenvalue has strictly positive squared overlap with $f$ in the sense of the whole eigenspace.

In fact, among pairs of probe spectral probabilities with matching moments through $m$, the first supported on $[a,b]$ and the second on $[a,b]\cup\{z\}$, the construction attains the **largest possible** second mass at $z$,
$$
\eta=\frac{2}{1+T_m^*(\chi(z))},\qquad
\chi(t)=\frac{2t-a-b}{b-a},\qquad T_m^*(\cos v)=\cos(mv).
$$
Here $T_m^*$ is the Chebyshev polynomial. This is an exact finite-moment obstruction. The paper's weak-band result instead varies the small weight for a fixed background.

## Why it works

**CHECKED.** Use descending nodes $x_i=\chi^{-1}(\cos(i\pi/m))$, $0\le i\le m$, and Lagrange coefficients $c_i=\prod_{j\ne i}(z-x_j)/(x_i-x_j)$. Their signs are $(-1)^i$. Interpolate $1$ and $T_m^*\circ\chi$ at $z$ to get $A=\sum_{i\ \mathrm{even}}c_i=(1+T_m^*(\chi(z)))/2$. Interpolation of arbitrary degree-$m$ tests gives matching moments for
$$
\mu=A^{-1}\sum_{i\ \mathrm{even}}c_i\delta_{x_i},\qquad
\nu=A^{-1}\left(\delta_z+\sum_{i\ \mathrm{odd}}|c_i|\delta_{x_i}\right).
$$
The test $(1+T_m^*\circ\chi)/2$ lies in $[0,1]$ on $[a,b]$ and equals $A$ at $z$. Equal integrals force any such extra mass to be at most $1/A$.

Use states $s=(x,y,\epsilon)$ with law $\pi=\mu\otimes\nu\otimes\mathrm{Unif}\{\pm1\}$, restricted to its support. Observe $f(s)=\epsilon$. Use $l(s)=x$ for chain zero and $l(s)=y$ for chain one. Put $c=\mathbb E_\pi(1-l)$. Hold the entire state with probability $l(s)$, otherwise refresh from $(1-l)\pi/c$, allowing the same state. Thus
$$
T(s,t)=l(s)\mathbf1_{s=t}+(1-l(s))(1-l(t))\pi(t)/c.
$$
This is reversible and its symmetric representative is a positive diagonal plus a positive rank-one matrix. The second eigenvalue is at most $\max l$ by restricting to the hyperplane orthogonal to the rank-one direction in the min–max principle. Equality follows from $f\,\mathbf1_{l=\max l}$. More generally $T^k f=l^k f$, since the refresh law has zero conditional sign mean. Thus the probe spectral laws are exactly $\mu,\nu$.

Fix the refresh pattern of the $m$ transitions. A segment has $k$ holds and $d\in\{0,1,2\}$ adjacent refresh transitions. If the observed sign changes inside a segment the probability is zero. Otherwise the joint pattern and word probability is
$$
\frac{\prod_{\text{segments}}\mathbb E_\pi[l^k(1-l)^d]}
     {2^{N+1}c^N}
$$
for $N$ refreshes. Each refresh contributes one factor at departure and another at arrival. These two transitions bordering any interior segment are distinct, so $k+d\le m$ even for consecutive refreshes. Only the matching moments enter. Sum over patterns to hide the refreshes.

## Limits

This is a stationary experiment with one sign, even though it includes all its multipoint laws through the horizon. It does not match closed periodic path laws, the full transition data or a family of Wilson actions. Taking the state space to grow with the horizon is essential to this construction.

**CHECKED example.** For $m=3$, $a=1/4,b=1/2,z=3/4$, the fast distribution has masses $7/15,8/15$ at $1/2,5/16$. The slow one has $56/75,7/30,1/50$ at $7/16,1/4,3/4$. [Direct state summation](../work/2026-12-23/b17/probe.py) on 12 states gives equality of all 128 sign and refresh records and lag-four difference $7/20480$ (log). [Lean](../work/2026-12-23/b17/Probe.lean) verifies the implication from matching rational moments to equal segment products and normalized expressions given the degree limits, the example moments and the cleared numerical inequalities below. The matrix realization, path factorization and polynomial extremality are hand proofs.

## Tried on

- Yang–Mills mass gap (2026-12-28) — CHECKED as a falsifier for abstract transfer arguments. Take $m=64$, $a=1/4,b=1/2,z=63/64$. Each matrix has $2\cdot33^2=2178$ states. For $D=32$ let $R=\mathrm{Tr}(T^{2D})/\mathrm{Tr}(T^D)^2$. The fast chain has $R\ge(1+2177/2^{32})^{-2}>1-1/900000$. The slow chain has $R\le1/(1+z^{32})<2/3$ since each powered eigenvalue is at most one. The full sign history out to the longer period agrees. The slow channel would by itself exceed the box budget. ARGUED. Require a Wilson-specific overlap, locality or multi-channel condition ruling out this pair before replacing the full trace by such data. The example settles no Wilson estimate.
- Hidden Markov model identification (2026-12-28) — CHECKED for the finite horizon above. The example defeats exact identification of the relaxation time from this observation law. A known bound on hidden dimension would change the test.
