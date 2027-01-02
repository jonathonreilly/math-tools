---
name: Canceling radial derivatives in a plaquette bound
does: Uses a polynomial extension normal to the group to save a power of inverse coupling in a one-step covariance drop.
use_when: The crossing kernel is an exponential of an inner product times a positive semidefinite complementary kernel.
kind: bound
field: Lattice gauge theory and harmonic analysis
status: proved
checked: CHECKED the feature-vector identity and derivative counting by hand. CITED the source's separate Lean report.
source: https://hexagonmath.org/2612.10764v1 · Reperta Laboratory and Jehu Lara, Theorem 4, §7. https://hexagonmath.org/2612.09725v2 · Proposition 7.
found: 2027-01-01
---

## Statement

**PROVED.** Use periodic Wilson U(1) or SU(2) in dimension $d\ge3$, sides at least four, $\beta>0$, in unit-sphere coordinates of dimension $N=2,4$. For a gauge-invariant slice function with real ambient polynomial extension $F$, adjacent slices $u,v$ satisfy
$$ E|F(u)-F(v)|^2\le \sum_{\alpha\ne0}\frac{\beta^{-|\alpha|}}{\alpha!} E|\partial^\alpha F(u)|^2. $$
In any weak infinite-volume limit with all sides tending to infinity, the centered plaquette spectral measure for one orientation has at most an atom at zero plus a density bounded for $\beta\ge1$ by $C(2\pi)^{-d}/(\beta^2\max_i\sin^2(q_i/2))$ with $C=57,137$ respectively.

## Why it works

**PROVED.** Factor the joint density into $w(u)w(v)e^{\beta u\cdot v}G(v,u)$ on invariant insertions. With feature vector $\Phi$ for the exponential, integrate the Gram kernel of $F\Phi-F(\beta^{-1}\partial)\Phi$ against $w w G$. Positivity and the product rule yield the derivative bound. Replace each argument of the multilinear plaquette by $u(3-|u|^2)/2$. Its derivative on the sphere projects onto the tangent plane. The cost of each first derivative squared is now $1-x_p^2$, whose expectation is at most $(N-1)/\beta$ from the nonnegative Laplacian insertion. Higher derivatives already cost two inverse powers. Diagonal reflections handle the directions in the plaquette plane in infinite volume.

## Limits

**ARGUED.** The same ambient polynomial must supply all derivatives. A growing loop can have a rapidly increasing derivative count. The density bound permits both zero momentum mass and arbitrarily soft positive energies.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Open.** For a simple loop of length $l$ the unmodified polynomial costs $((1+N/\beta)^l-1)/N$. Test whether the tangent loss per link remains small for the actual extended observable. A single plaquette estimate cannot supply that fact.
