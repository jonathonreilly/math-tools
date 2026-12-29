---
name: Block pinning of an adjoint covariant Laplacian
does: Bound the lower spectral tail on every repeated cover from two plaquette axes and a positive fraction of good sites per block.
use_when: A positive Gaussian factor transports adjoint vectors and a pointwise curvature bound fails on commuting backgrounds.
kind: decay-and-gaps
field: Random operators and lattice gauge theory
status: conditional
checked: Codex derived the SU(2) cap, block estimate and determinant bound by hand. Lean 4.37.1 checked selected algebra and counting only.
source: https://hexagonmath.org/2612.07532v1 §2 Theorem 2.1 and https://hexagonmath.org/2612.07530v1 §§3 and 5 for local assembly and separated tests. Reader extension of library plaquette-pinning.md and paired-gaussian.md, related to https://arxiv.org/pdf/2612.40867 §II (29)–(37).
found: 2026-12-27
---

## Statement

**CHECKED · New estimate under the Wilson law.** Use the four-dimensional periodic lattice of integer side D≥3, with probability proportional to
\[
 \exp\!\left(\beta\sum_p\tfrac12\operatorname{Tr}U_p\right)\prod_e dU_e,\qquad K=1+6\beta,\quad\beta\ge0 .
\]
Use Haar probability on each positive link and one term per geometric plaquette. Repeat the same field periodically on every side L a positive integer multiple of D. On real three-vectors define
\[
 E_L(u)=\sum_{x,i}\|u_x-\operatorname{Ad}(U_{x,i})u_{x+e_i}\|^2
 =\langle u,A_Lu\rangle,\qquad \lambda=\inf_{D\mid L}\min\operatorname{spec} A_L .
\]
For integers ℓ≥1 with 2ℓ≤D, and t≥1, put B=1024K+9ℓ². Then
\[
 \Pr\{\lambda<1/(Bt)\}\le D^4\,2^{-\ell^4/2}\,t^{-\ell^4/4}. \tag{1}
\]
For D≥16 take ℓ=ceil((24 log₂D)^{1/4}). Then 2ℓ≤D since log₂D≤D and (24D)^{1/4}+1≤D/2 on that range. The prefactor is ≤ D⁻⁸. In particular if β grows proportionally to log D this gives a floor of order 1/β with that failure probability.

**CHECKED · Paired Gaussian only.** Let G_L be the Lebesgue integral of exp(−E_L/2). For Ψ=16 log G_D−log G_{2D} under the small-torus Wilson law,
\[
 D\ge16,\quad D\ge16\sqrt B\log D
 \quad\Longrightarrow\quad E|\Psi|<1/200. \tag{2}
\]
Use the displayed logarithmic choice of ℓ. This includes the earlier sufficient condition D≥2²⁷ K². For β=O(log D) and any fixed q,N>0, E(exp(q|Ψ|)−1)=O_{q,N}(D^{-N}), with constants also depending on the coupling bound. The measure carries no determinant tilt. These are results for a quadratic factor in a repeated background.

**CITED · Scope.** The earlier library entry used a net on the fibre sphere and a search along a line. Paper 32 assembles frustrated squares in a Bethe Hessian. Paper 30 uses separated tests and controls their abundance. Neither states (1) or (2). The stronger rotation as a test axis, the conditional spherical density and the block argument below are derived here.

## Why it works

**CHECKED · Uniform cap without a net.** Conditional on all other links, a unit quaternion U has density proportional to exp(κ Re(hU)) for some unit h and 0≤κ≤6β. Each of the six terms is linear in the quaternion, of norm at most one before multiplication by β. The same form holds for a square holonomy W varying just this edge, by left and right multiplication and inversion.

For fixed unit v, Ad(W)v under Haar is uniform on the two-sphere. The fibres are great circles W₀ exp(tv) in the unit quaternions with uniform phase. On such a fibre the averaged unnormalized density is I₀(κr), where I₀(z) is the circular average of exp(z cos t), and r is the length of the projection of the linear functional’s unit vector on the fibre plane. As the fibre varies, r² is uniform on [0,1]. Indeed r² is the sum of two squared coordinates of a Haar unit quaternion after rotating the functional back by W₀⁻¹. Normalizing four independent real standard normals gives the ratio of one of two independent equal-rate exponentials to their sum. By pairing opposite phases I₀ is increasing for z≥0. Also I₀(κr)≥exp(−κ(1−r²))I₀(κ). The full average is at least I₀(κ)(1−exp(−κ))/κ ≥ I₀(κ)/(1+κ), by continuity at zero. The projected density is thus ≤ K relative to uniform area.

At x use positive squares 12 and 34, based at x, with holonomies W₁,W₂. Define
\[
 b_x=\min_{|v|=1}\sum_{i=1}^2\|v-\operatorname{Ad}(W_i)v\|^2.
\]
If their imaginary quaternion parts are p,q, their displacements at v have lengths X=2|p×v| and Y=2|q×v|. When |p|≥|q| and p≠0 set n=p/|p|. Splitting q along v and across it gives 2|q×n|≤Y+X. Thus b_x<a implies that the other rotation moves this axis by less than √(2a). If both imaginary parts vanish take any fixed axis. Union the two possible orders. For each order fix the proposed axis by revealing its entire square and condition away one edge of the other square. Drop the ordering restriction when bounding this probability. The spherical cap has area fraction a/2 for 0<a≤1. Hence
\[
 \Pr\{b_x<a\}\le Ka .
\]
The same bound multiplies for any family of edge-disjoint pairs of squares. After fixing one order for every pair, expose a private edge last, bound that conditional event, and repeat. No independence of Wilson plaquettes is assumed.

**CHECKED · Many good sites.** Partition each period into consecutive intervals of sizes ℓ through 2ℓ−1 by distributing the remainder, with at least two intervals per coordinate. Repeat the boxes. In a box of n sites take the larger checkerboard class, size h≥n/2. Its pairs are edge-disjoint since two distinct bases sharing an edge differ by one coordinate step and there is no internal periodic wrap. With a=1/(16Kt), the probability of at least half the selected sites being bad is ≤ 2^h(Ka)^{ceil(h/2)} ≤ 2^{-h} t^{-h/2}. Take a union bound over at most D⁴ boxes. Otherwise every box has at least n/4 good sites.

For w_x=|u_x| and box mean m, let V=Σ_box(w_x−m)². Summing m²≤2w_x²+2(w_x−m)² over good sites gives Σ_box w_x²≤8Σ_good w_x²+9V. On a path of length d in vertices, write the variance sum as 1/d times the sum of squared pair differences over unordered pairs. Telescoping, Cauchy and the ≤d²/4 pairs crossing any edge give a bound d²/4 times the edge sum. Tensorize by successive conditional variances on independent uniform coordinates and Jensen. Thus V≤ℓ² times the internal edge energy, since |w_x−w_y|≤‖u_x−Ad(U_{xy})u_y‖. Telescoping around each square loses four and every edge occurs twice over all bases of the two shapes. Hence Σ b_x w_x²≤8E_L. Summing the boxes gives ‖u‖²≤(64/a+9ℓ²)E_L≤Bt E_L simultaneously on all repeats. This proves (1).

**CHECKED · Retaining the line alternative.** For D≥max(3,2m) take m centres x+2je₁, 0≤j<m. Failure to find b≥a costs ≤(Ka)^m per x. Move from each origin to one good centre. A centre has at most m preimages. The triangle inequality squared costs two, and the path error after summation costs at most 2a[2(m−1)]² E_L by extending each edge sum to full length. Thus with C_m=16m+8(m−1)² one has Pr{λ<s}≤D⁴(K C_m s)^m for 0<s≤1/C_m. This also proves almost sure positivity even at small D.

**CHECKED · Determinant budget.** All eigenvalues lie in [λ,16] by the edge triangle inequality. Write X=1/λ. The Chebyshev expansion from the library’s paired-gaussian.md gives, with r=(4√X−1)/(4√X+1),
\[
 |\Psi|\le96D^3r^D/(1-r)\le384D^3\sqrt X\exp(-D/(2\sqrt X)).
\]
Indeed the scalar log on [λ,16] has nonconstant Chebyshev coefficients of modulus 2r^j/j by factoring the affine spectral variable as a constant times 1−2r cos θ+r². Every walk of degree below D closes on the repeated cover whenever it closes on the base. Those traces cancel. Each remaining Chebyshev trace costs at most its dimension. Here √X≥1/4 and log r≤−1/(2√X), with r=0 by continuity. From (1), E[√X on X>B]≤2√B D⁻⁸ by integrating the tail. On X≤B the exponential is ≤D⁻⁸ in (2). Consequently E|Ψ|≤1152√B D⁻⁵≤72/(D⁴ log D)<1/200. For D≥2²⁷K² use log₂D≤√D, B≤181√D and log D≤D^{1/4}.

**CHECKED · Very small eigenvalues.** A logarithmic loss suffices for exponential moments. Put Q_L=I−A_L/16. This is a half-lazy nearest-neighbour walk with orthogonal matrices on moving steps, spectrum in [0,1−λ/16]. Up to volume terms log G_L is half the sum of tr(Q_L^n)/n over n≥1. Through n≤D² the absolute paired trace difference is at most 16pD⁴ times the probability that the free walk on ℤ⁴ lands on a nonzero multiple of D, p=3. A free point probability is ≤ C n⁻² exp(−c|x|²/n). Indeed Fourier inversion bounds the maximum by C n⁻² since the multiplier 1/2+Σ cos θ_i/8 is nonnegative and ≤ exp(−c|θ|²) on the frequency cube. Split into two comparable times, one displacement at least |x|/2, and use the bounded-step exponential tail in each coordinate for that half. The summed cost is bounded by C Σ_{n≤D²} D⁴ n⁻³ exp(−c′D²/n)=O(1) by dyadic grouping. For n>D² the scalar periodized trace at floor(n/2) is bounded by a constant on both tori by the same point bound. The remaining powers cost exp(−nλ/32). Therefore |Ψ|≤C_p(1+log₊(X/D²)).

For a requested polynomial saving choose ℓ=ceil((A log₂D)^{1/4}) with fixed A sufficiently large. On X≤B the Chebyshev estimate is smaller than any inverse power. On X>B integrate the last logarithmic bound after exponentiation by (1), taking ℓ⁴/4>qC_p+1 and A/2>N+5. This proves the assertion.

**CITED · Other groups retained from the library.** For a fixed compact connected group, a unitary r-dimensional plaquette representation with interaction β Re tr/r, and real orthogonal p-dimensional transport without invariant vectors, the same superpolynomial exponential-moment conclusion holds. The earlier argument takes H=e(1+2K)^{2r²} as a one-link density bound. A covering by radius 1/K balls in normalized Hilbert–Schmidt distance costs ≤(1+2K)^{2r²}, and log weight changes by ≤1 in such a ball. For l>p and D≥max(3,l), use l loops from each base along stems of j steps in direction 1 to squares 23 and back, 0≤j<l. Each has a private edge. Haar probability of moving a fixed unit vector by ≤d is ≤3d by packing its connected orbit at radial spacings 3d out to distance one, possible since the orbit mean vanishes. With B_l=l(2l+2)² and 0<s≤1/B_l the earlier net bound is D⁴ 5^p(6H)^l (B_l s)^{(l−p)/2}. Indeed take a net of radius √(B_l s)/2, use the displacement test at twice √(B_l s) on each loop and sum the loop energies. Choosing l large and splitting at s=D^{−1/2} gives the moment conclusion via the same logarithmic bound. The SU(2) cap improvement above need not extend.

## Limits

**CHECKED** [Lean file](../work/Pinning.lean) and [axioms](../work/pinning.log) verify the scalar axis estimate from the displacement comparison, the elementary mean inequality, the block combination, the powers of two in the subset cost and a scalar margin. The Haar geometry, event selection, variance tensorization, determinant expansion and limits are hand checks. No Lean proof of (1) or (2) as a whole is claimed.

**CHECKED** The U(1) adjoint fixes every vector, so b_x is identically zero. A charged representation can behave differently. Flat SU(2) configurations also obstruct a deterministic positive floor. Even the Wilson action Hessian can be negative. At one link −I and all others I, varying the exceptional link to −diag(exp(it),exp(−it)) gives second derivative −6β from its six plaquettes.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED, worked for the auxiliary adjoint determinant under the genuine untilted small-box Wilson law. For fixed real determinant powers the [tilt estimate](clipped-determinant.md) works by clipping the low eigenvalues and then removing the cutoff. ARGUED, first require a decomposition of the actual pressure into such a paired term and a uniformly small residual. For other weights retest the conditional one-link bound. Check that the background is genuinely repeated before cancelling short walks. Two independent Wilson partition functions have different background integrations. The estimate does not supply their ratio, a physical transfer gap or a continuum theory.
- Random magnetic operators (2026-12-27) — ARGUED, test the projected cap on the stabilizer quotient before transferring to larger groups. A common invariant direction immediately fails.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Controlled a moving covariant spectral projector under the squared actual response and allowed the color axis to depend on the sample. Outcome: PROVED (255)–(258). The low spectral tail has no volume prefactor. Estimating just the bottom eigenvalue would count too many distant bad boxes. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
