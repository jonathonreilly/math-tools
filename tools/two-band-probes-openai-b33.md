---
name: Two-band signed probes under a positive budget
does: Extract a signed character sum from one-sided estimates for nonnegative profiles.
use_when: A scalar baseline can be priced uniformly and the allowed shifts cannot return inside either band.
kind: comparison
field: Arithmetic geometry
status: proved
checked: Codex checked centering, clipping, the trace identity and the reflected-sign reduction. Lean checked its scalar algebra. The explicit formula and upstream analytic estimates were not verified.
source: "[Width cancellation and profile probes](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L1041-L1218) · [Scalar input in §11.3](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L47111-L47160) · [§11.4 and start of §11.5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L47208-L47268)"
found: 2026-12-26
---

## Statement

PROVED. Let $Q$ be a coupling and $u,v$ centered in its respective marginals, with $|u|\le a$, $|v|\le b$. If
$$E_Q[(a+u)(b\pm v)]\le ab+\epsilon_\pm,$$
then $-\epsilon_-\le E_Q[uv]\le\epsilon_+$. The more useful form is a weighted sum. Let $I,J$ be ordered disjoint intervals of length at most $h$, $G$ compact with Haar probability, $u,v$ real Haar-centered of modulus at most 1. For finitely many shifts $l>h$ with weights $w_l$ let $H_l\in G$ have any law independent of Haar $g$. Put
$$F_\pm(t,g)=1_I(t)(2+u(g))+1_J(t)(2\pm v(g)),\quad f(t)=2(1_I+1_J)(t).$$
Define $T(F)=\sum_l w_l\int E[F(t,g)F(t+l,gH_l)]\,dt$. If $T(F_\pm)-A\le C_\pm$ and $A-T(f)\le D$, then
$$-C_--D\le \sum_l w_l|I\cap(J-l)|\,E[u(g)v(gH_l)]\le C_++D.$$
The same holds by absolutely convergent summation. A preliminary width bound $(w-\mu)\nu\le D_0\le w\nu+\sum\xi_I-R$ removes $w$ and gives $R\le\mu\nu+\sum\xi_I$.

## Why it works

CHECKED. Haar invariance kills both linear terms. Only $I\to J$ remains, so the mixed term changes sign everywhere. For equal lengths $h$ and center separation $d$ the overlap is $(h-|l-d|)_+$. For a finite-dimensional unitary representation $\rho$, let $\Pi=\int\rho(g)\,dg$ project onto invariant vectors. In a basis adapted to the invariant complement take all real and imaginary entry functions of $\rho(g)-\Pi$. Each has modulus at most one, is centered and the sum of the paired products at $g,gH$ is
$$\operatorname{Re}\operatorname{tr}((\rho(g)-\Pi)^*(\rho(gH)-\Pi))
=\operatorname{Re}\operatorname{tr}\rho(H)-\operatorname{rank}\Pi.$$
Entrywise costs can add up to twice the square of the complement dimension times the individual bound.

PROVED. In the paper $h<\log 2$ excludes every internal prime-power lag. The numerators above sit over a fixed radial weight. Polynomial probes square at twice the degree. For a linear probe clipped to $[-c,c]$ with original modulus at most one, truncate $2\pm u$ to $[2-\min(c,1),2+\min(c,1)]$. Squaring commutes with these comparisons on the positive axis. A nonnegative submodular cost bounds each min or max by the sum of the two costs.

## Limits

CITED. The scalar explicit-formula bound uses the companion Dedekind result. Two signs must keep the coupling fixed. Changing either marginal, allowing internal shifts or retaining a large scalar error spoils cancellation. The algebra alone supplies no uniform budget or decay.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth testing on two separated time slabs with identical boundary pins and the scalar contribution separately subtracted. For a positive compressed transfer $T$ and $N$ orthonormal centered probes $f_j$, average the quadratic form on $\sum_j\epsilon_j f_j$ over fair signs to get $\sum_j\langle f_j,T f_j\rangle$. Test the cost of keeping this entire signed sum positive by adding a baseline, uniformly in $N$ and cutoff. CHECKED obstruction · $T=\varepsilon I_N$ costs $N\varepsilon$ in trace despite good individual bounds. Even every unit-vector bound misses that multiplicity. A full operator contraction would instead need control on a dense set of combinations in the physical norm at one positive time.

### CHECKED · A bounded positive test for the full physical norm

This is my transfer of the two-sign argument, conditional on a specified reflection-positive phase. Fix a nonnegative self-adjoint Hamiltonian $H$ with vacuum $\Omega$. Assume centered real observables $F$ span a real linear class whose state vectors $v_F$ are dense in the real vacuum complement, with the complex theory its complexification. Require the following representation for **every** linear combination in that class. For $t=0,\tau$ the law $Q_t$ of a reflected pair $X,Y$ has the same centered marginal of finite variance $s^2>0$ at both ends and times, and
$$E_{Q_t}XY=\langle v_F,e^{-tH}v_F\rangle,\qquad r_t=E_{Q_t}XY/s^2.$$
In particular $0\le r_\tau\le r_0\le1$. The norm squared of $v_F$ is $s^2r_0$, which can be much smaller than $s^2$. Zero-variance representatives are harmless when they represent zero.

Use $m$ independent copies of the **pair** under each law. Draw independent standard normal coefficients $g_j$, independent of the pairs, and use the same coefficients on both sides. Set
$$U=\operatorname{sgn}\sum_jg_jX_j,\qquad V=\operatorname{sgn}\sum_jg_jY_j,$$
with sign zero at zero. Let $P_t^\pm(m)=E[(1+U)(1\pm V)]$, including the Gaussian average. Both integrands are in $[0,4]$.

**Test.** At one common physical $\tau>0$ require for every such $F$
$$\limsup_{m\to\infty}\left[2P_\tau^+(m)+P_0^-(m)\right]\le3.$$
Then $\langle v,e^{-\tau H}v\rangle\le\|v\|^2/\sqrt2$ for every $v\perp\Omega$. Conversely, a gap $\Delta>0$ on this space gives the test for $\tau\ge(\log 2)/\Delta$.

**Derivation.** Simultaneous sign reversal gives $P_t^\pm=1\pm E[UV]$. With nonzero sample vectors the Gaussian direction in their plane separates them with probability their angle divided by $\pi$. Thus the conditional product mean is $(2/\pi)\arcsin$ of their normalized dot product, also valid for collinear nonzero vectors. The law of large numbers gives limiting dot product ratio $r_t$ and vanishing probability of a zero vector. Bounded convergence applies. Write $\theta=\arcsin r_0$. The test becomes $2\arcsin r_\tau\le\theta$. Put $x=\sin(\theta/2)$. Then $0\le r_\tau\le x$, $x^2\le1/2$, and
$$r_0^2=4x^2(1-x^2)\ge 2r_\tau^2.$$
Continuity and spectral calculus give the claimed contraction and gap at least $(\log 2)/(2\tau)$. Conversely $r_\tau\le r_0/2\le x$ suffices. [Bands.lean](../work/Bands.lean) ([log](../work/Bands.log)) checks sign symmetrization, scalar subtraction and the last algebraic implications. The probability, trigonometry and spectral argument are hand checks.

**ARGUED · First failure tests.** Take a free low-frequency mode with $r_0=1$ and $r_\tau=e^{-\omega\tau}$. As $\omega\downarrow0$ the test's left side tends to 4. Check also $r_0\downarrow0$. A fixed tolerance in the limiting budget can hide a mode with $r_\tau/r_0$ arbitrarily near one. Using independent Gaussian directions on the two sides erases every correlation. The desired estimate has to keep the shared directions and pay for all copies together. The quantifiers here concern the limiting phase. Interchanging the replica and cutoff limits would need justification. The paper supplies no such estimate for Wilson fields.
