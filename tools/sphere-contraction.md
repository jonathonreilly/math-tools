---
name: Grace contraction on a sphere
does: Certify a nonzero spherical average by testing a polynomial on a closed complex ball.
use_when: A product measure lives on spheres and the factors admit complex zero exclusion.
kind: local-to-global
field: Statistical mechanics and several complex variables
status: proved
checked: Hand check by Codex of the lightlike Hessian sign, limiting root argument and Wilson obstruction. No author Lean replay.
source: https://hexagonmath.org/2612.05780v1 §§2–5, in particular §3.4 and §4
found: 2026-12-22
---

## Statement

PROVED. Take $D\ge2$, $N\ge0$ integral, and a complex polynomial $P$ of degree at most $N$ on the real unit sphere in $\mathbb R^D$. Use the bilinear dot product and put $Q=q\cdot q$ for $q\in\mathbb C^{D-1}$. Clear denominators in
$$p(q)=(1+Q)^N P\left(\frac{1-Q}{1+Q},\frac{2q}{1+Q}\right).$$
If $p$ never vanishes where $|q|^2+\sqrt{|q|^4-|Q|^2}\le1$, then the uniform average of $P$ is nonzero. Spherical heat evolution in the same coordinates preserves nonvanishing on the **open** ball.

PROVED application. On any finite graph with uniform independent unit spins integrate the exponential of
$$\sum_x h_x\cdot s_x+\sum_{xy}\left(J_{xy}s_{x1}s_{y1}+s_{x\perp}^t K_{xy}s_{y\perp}\right),$$
counting each edge once. Real matrices with $\|K_{xy}\|_{\rm op}\le J_{xy}$ and fields with $\Re h_{x1}>|\Im h_{x\perp}|$ give a nonzero integral.

## Why it works

Perturb the heat equation by a small inward dilation of the argument. At first contact, flatten the domain to the tube over the future timelike cone. At a simple zero on a nonzero null ray $ic\nu$, $\nu=(1,n)$, $|n|=1$, write $g$ for the chart polynomial and $A(z)=\partial_0g(z\nu)$. Hurwitz on shifted rays forces $g(z\nu)=0$ and its tangential derivatives to vanish. A real tangent displacement $\epsilon x$ plus $\epsilon^2 b e_0$ with $\Im b>0$ forces $\Im(g''[x,x]/A)\ge0$ at contact. CHECKED by expanding with $x_j=e_j+n_j e_0$,
$$\sum_jg''[x_j,x_j]=\square g+2A'(ic),\qquad \square=\sum_j\partial_j^2-\partial_0^2.$$
Since $A$ has no upper-half-plane zeros, $\Im(A'/A)\le0$. This gives the sign forbidding first inward motion. The paper treats the vertex separately and removes perturbations by Hurwitz.

If the mean vanished, a small mean-preserving perturbation and rescaling the heat flow leave a generic linear harmonic $a\cdot s$. On one coordinate disc its numerator has roots with product $-1$ and sum $2a_2/a_1$ of nonzero real part. CHECKED that both cannot have modulus one, so one is inside. For products, shrink all ball arguments before integrating one at a time, then use Hurwitz and a nonzero normalization. Decompose transverse contractions into convex sums of orthogonal maps before approximating exponentials by powers.

## Limits

Check the cleared polynomial even at $1+Q=0$. On the complex circle $s_1+i s_2$ never vanishes yet has zero mean. No bound on the distance of field zeros from the origin follows at zero field. The paper reports a Lean proof. I did not audit the genericity and chart lemmas or replay that project.

## Tried on

- Yang–Mills (2026-12-22) — **failed for direct Wilson contraction**. CHECKED by hand with separate Lean algebra. At one link in four dimensions, take three incident staples with the three oriented pinned links each equal to $Q(z)=\mathrm{diag}(e^{iz},e^{-iz})$, and three with $Q(-z)$, where $z=\pi/6+it/3$. Invert reversed links. Each pin is in the open rotor tube since $\cos(\pi/6)\cosh(t/3)>\cos(\pi/6)|\sinh(t/3)|$. The products sum to $-6i\sinh(t)I$. The exact remaining integral is the characteristic function of a single uniform $S^3$ coordinate at $6\beta\sinh t$, up to a nonzero factor. It equals 1 at zero and is at most $-1/45$ at 4 by the degree-eight cosine majorant and even moments $1/4,1/8,5/64,7/128$. Thus for every $\beta>0$ some $t>0$ gives a zero. This concerns a partial integral with complex pins. It does not imply a zero of the full partition function.
- ARGUED — applicable to the Lee–Yang edge problem for vector spins. Locating the first zero still requires quantitative estimates.
