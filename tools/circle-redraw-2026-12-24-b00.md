---
name: Fixed and random circle redraws under a linear tilt on SU(2)
does: Bound variance by 200 times the random-axis loss, or uniformly by three fixed losses whose sharp summed gap tends to one.
use_when: A linear field destroys the Haar projection bound or gauge symmetry identifies all averaged directional costs.
kind: comparison
field: Compact group probability
status: claimed
checked: CHECKED by Codex by truncating the three-step kernel and a transverse trial. Lean checks coordinate, block and constant inequalities only. The operator limit is a hand argument.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/amm-quasi-hamiltonian.html §4, AI 2.10–12 (separate tangent directions, inspiration only), https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/annular-khovanov-sl2.html §7. Derived here, extending LIBRARY tools/circle-redraw.md and testing against tools/tilted-angle.md
found: 2026-12-28
---

## Statement

**ARGUED · New comparison, independent of the papers' theorems.** On unit quaternions \(q=(s,u)\) use \(d\mu_t=Z_t^{-1}e^{ts}\,d\sigma\), where \(\sigma\) is probability Haar and \(t\ge0\). For a unit imaginary axis \(i\), let \(P_i\) be conditional expectation on the left circle \(e^{i\theta}q\), with angle density proportional to \(\exp(t\,\mathrm{Re}(e^{i\theta}q))\). Let \(J\) be expectation under \(\mu_t\) and \(D_i(f)=\|(I-P_i)f\|_2^2\). For **any orthonormal triple** of axes, set
\[
g(t)=\inf_{\operatorname{Var}_{\mu_t} f>0}
\frac{D_1(f)+D_2(f)+D_3(f)}{\operatorname{Var}_{\mu_t} f}.
\]
Then \(\inf_{t\ge0}g(t)>0\) and \(g(t)\to1\) as \(t\to\infty\). With **any two** fixed axes the analogous infimum is at most \(30/t\) for \(t>0\). For a uniform random axis \(a\in S^2\), put \(E=\mathbb E_aD_a(f)\). The following bound holds for every finite tilt, and the best multiplier tends to 3 as the tilt grows:
\[
E\le\operatorname{Var}_{\mu_t}f\le200 E .
\]
This replaces the library's random-axis multiplier 13116. The argument for the fixed triple below is qualitative at intermediate tilts.

## Why it works

**CHECKED · Upper tests.** For one axis write \(z=u\cdot i,\ w=u-zi\). The vector \(sw-z\,i\times w\) is constant on that circle, since the scalar pair \((s,z)\) and the transverse pair rotate through the same angle. The squared error from \(w\) is
\[
((1-s)^2+z^2)|w|^2\le 2(1-s)|u|^2.
\]
For a unit vector transverse to the axis the corresponding linear coordinate has variance \(\mathbb E|u|^2/3\). With \(h=1-s\), integrate the derivative of \(h^{5/2}(2-h)^{3/2}e^{-th}\) on \([0,2]\) to get
\(t\mathbb E[h|u|^2]\le(5/2)\mathbb E|u|^2\).
Thus each transverse loss ratio is at most \(15/t\). Take a coordinate perpendicular to both chosen axes. For an orthonormal triple the remaining axis costs at most one. This proves the two-axis obstruction and \(\limsup g\le1\). Averaging triples gives a random-axis gap at least \(g(t)/3\). For the reverse limit use the same three coordinate tests. Their total loss divided by the variance of one coordinate is at most \(1+30/t\) for any axis, by changing orthonormal basis to include that axis. The three averaged losses are equal by isotropy. This proves the asserted limiting multiplier once the fixed-triple limit is established.

### An explicit bound with a random axis

**CHECKED by hand · Kernel.** This part does not require the sweep limit. Write \(K\) for the averaged redraw kernel. For \(x\ne\pm y\) at geodesic distance \(\theta\), let \(R\) be the largest real part on their great circle. Then
\[
\frac{K(x,dy)}{\mu_t(dy)}
=\frac{Z_t}{2I_0(tR)\sin^2\theta}
\ \ge\ \frac{1}{(t+2)\sin^2\theta},\qquad
I_0(v)=\mathbb E_\alpha e^{v\cos\alpha}
\]
with \(\alpha\) uniform on a circle. Indeed \(ax\) is a uniform unit tangent. Folding the angle gives the untilted radial density \(1/\pi\) against Haar density \(2\sin^2\theta/\pi\). Tilting the pair contributes the ratio of normalizers. This derives the kernel of the earlier entry.

For the improved lower bound, \(m=I_0'/I_0\) is nonnegative by symmetry. Integration by parts gives \(m=t\mathbb E_t\sin^2\alpha\) for the tilted circle at the pole, so \(Z_t/(2I_0(t))=m/t\) for \(t>0\). Differentiating gives \(m'=1-m/t-m^2\). Compare with \(t/(t+2)\). Near zero \(m=t/2+O(t^3)\) is larger, and at a positive crossing the derivative of the difference would be \(3t/(t+2)^2>0\). Hence the lower bound by monotonicity of \(I_0\), including \(t=0\) by continuity.

**CHECKED by hand · Core and tail.** For a density proportional to \(\sin^k\alpha\,e^{-\lambda(1-\cos\alpha)}\) on \([0,\pi]\), for \(k=0,2\) and \(\lambda\ge0\),
\[
\Pr[\lambda(1-\cos\alpha)>L]\le2^{k+1}e^{-L/2}.
\]
Use exponential Markov at \(1/2\). In the integral with half parameter put \(\alpha=2v\), use \(\sin(2v)\le2\sin v\) and \(1-\cos(2v)\ge2(1-\cos v)\) on \([0,\pi/2]\), then enlarge the interval.

The energy is half the mean squared difference across \(K\). For \(t\le160\) the kernel bound gives \(\operatorname{Var} f\le162E\) at once. For \(t>160\) use \(C=\{t(1-s)\le20\}\) and subtract the mean on \(C\). Write \(M=\int_C |f|^2\,d\mu_t\), \(B=\int_{C^c}|f|^2\,d\mu_t\). The spherical tail bound gives \(\mu_t(C)\ge1-8e^{-10}>99/100\). Within \(C\), \(\sin^2\theta\le|x-y|^2\le160/t\) by going through the pole. The kernel ratio is at least \(1/162\). Thus \(E\ge \mu_t(C) M/162\).

Here is the improvement on the previous tail argument. At \(x=(s,u)\), set \(R_a=\sqrt{s^2+(u\cdot a)^2}\) and let \(A\) be the event \(t(R_a-s)>10\). If \(U\) is the cosine between \(a\) and \(u\), then \(1-R_a\le(1-s)(1-U^2)\) by factoring \(1-R_a^2\). For each \(x\notin C\), \(U^2\ge1/2\) suffices for \(A\), a probability greater than \(1/4\). At the south pole every axis suffices. Conversely on every fixed orbit the conditional probability of \(A\) is at most \(2e^{-5}<1/64\) by the circle tail bound. Split \(f=(f-P_a f)+P_a f\) on \(A\). The second term is constant along that orbit. Therefore
\[
B/4\le\mathbb E_a\int_A |f|^2\,d\mu_t
\le 2E+2(M+B)/64 .
\]
Combine with \(M\le164 E\) to obtain \(\operatorname{Var} f\le M+B\le200 E\). [Lean](../work/Veto.lean) checks the crossing and final algebra, with [output](../work/veto-01.log). This comparison alone is effective for every tilt.

### A fixed triple and its large-tilt limit

**CHECKED · Reduction to a sweep.** On the mean-zero space set \(\epsilon=\max_{i,j,k\ \mathrm{distinct}}\|P_iP_jP_k\|\). The column \(T f=(P_i f)_i\) gives \(T^*T=\sum_i P_i\). The off-diagonal part \(B\) of \(TT^*\) has blocks \(P_iP_j\). For distinct \(i,j,k\) the row \([P_iP_j,P_iP_k]\) has squared norm at most \(1+\epsilon\). Indeed its adjoint times itself has diagonal contractions and cross block \(P_jP_iP_k\). Hence each diagonal block of \(B^2\) has norm at most \(1+\epsilon\), and off-diagonal blocks at most \(\epsilon\). The row sum bound gives
\[
\|\sum_iP_i\|\le1+\sqrt{1+3\epsilon},\qquad
g(t)\ge2-\sqrt{1+3\epsilon}.
\]
It remains to show \(\|P_1P_2P_3-J\|\to0\) in every order. On \(0\le t\le T_0\) the density ratio between its maximum and minimum is at most \(e^{2T_0}\). Both the variance and each loss are infima of squared distances to fixed subspaces. The [Haar two-axis bound](two-axes.md) therefore gives \(g(t)\ge e^{-2T_0}/2\) there.

**ARGUED · Uniform tail removal.** Let \(R_i=(s^2+u_i^2)^{1/2}\), constant on an \(i\)-circle. Its maximum real part is \(R_i\). Write \(G_i\) for multiplication by the indicator \(t(R_i-s)\le L\). On each circle the probability of the complement is at most \(2e^{-L/2}\). Indeed in angle from the maximum the density is proportional to \(e^{-\lambda(1-\cos\theta)}\) with \(\lambda=tR_i\). The integral at half \(\lambda\) is at most twice the integral at \(\lambda\), by \(\theta=2v\) on \([-\pi,\pi]\). Apply exponential Markov. Since \(P_i f\) is constant on each circle,
\[
\|P_i-G_iP_iG_i\|\le2\sqrt{2}\,e^{-L/4}.
\]
Replacing all three thus costs at most \(6\sqrt2\,e^{-L/4}\). Both ends of every remaining step obey its cutoff. In particular \(u_i^2=(R_i-s)(R_i+s)\le2L/t\) there.

**ARGUED · Exceptional orbits.** Fix \(L\) and \(0<\delta<1/2\). In the truncated sweep first discard paths starting with \(R_1<\delta\). The first rotation sweeps the components 2 and 3 on a circle of radius \(\sqrt{1-R_1^2}\). Entering the next good set requires \(|u_2'|\le\sqrt{2L/t}\). The allowed angles have length \(O(\sqrt{L/t})\) for large \(t\). The angular density is bounded by \(C\sqrt{1+tR_1}\), by integrating within \((1+tR_1)^{-1/2}\) of its peak to bound the denominator. Thus the discarded positive kernel has row mass \(O(\sqrt L\,(\sqrt\delta+t^{-1/2}))\). Its adjoint has row mass at most 1 since the uncut moves preserve \(\mu_t\). By the Schur test the discarded operator norm costs at most the square root of the first bound. This step prevents a rare orbit far from the peak from spoiling norm convergence.

**ARGUED · The remaining kernel.** With \(R_1\ge\delta\), throughout the three steps \(s\ge\delta-3L/t\), because a good output loses at most \(L/t\) from the orbit maximum. For large \(t\) each \(R_i\ge\delta/2\). In the scalar and \(i\)-coordinate plane each end is within \(\sqrt{2R_i L/t}\) of \((R_i,0)\). Dividing twice this distance by \(R_i\) bounds the full quaternion chord of that rotation. So each step moves by \(O_{\delta,L}(t^{-1/2})\), and since each of the three components is small at its own step, all are that small throughout.

Here are details for passing from this support estimate to operator norm convergence. Use coordinates \(a=\sqrt t\,u\) on the north hemisphere. The rescaled density converges uniformly on bounded sets to the standard three-dimensional normal density \(\phi_3\). Indeed before normalization it is proportional to \(e^{-t(1-s)}/s\). On \(s\ge1/2\) this is bounded by \(2e^{-|a|^2/2}\), and the rest of the original sphere contributes exponentially little compared with \(t^{-3/2}\) after removal of \(e^t\).

Use the actual angles from the current point, in \((-\pi,\pi]\), rescaled as \(v_i=\sqrt t\,\theta_i\). They lie in a fixed bounded box. For bounded \(a,v\), multiplying quaternions gives the final coordinate \(b=a+v+O(t^{-1/2})\), also in first derivatives in \(v\), in sweep order. The Jacobian tends to one. On any such enlarged box the map is injective for large \(t\) since its difference from a translation has Lipschitz constant less than one. Every fixed interior inverse \(v=b-a\) persists by the contraction mapping theorem on a small ball about it.

At step \(i\) the angle of the current \((s,u_i)\) from its maximum, multiplied by \(\sqrt t\), tends to \(a_i\). Earlier steps change different components to first order. Thus the conditional density in \(v_i\) tends to \(\phi_1(a_i+v_i)\). This follows by the same Gaussian limit, using \(1-\cos\theta\ge2\theta^2/\pi^2\) for domination. The two cutoff tests tend to \(a_i^2/2\le L,\ b_i^2/2\le L\). Dividing the product density by the output marginal density cancels \(\prod_i\phi_1(b_i)\).

Consequently the kernel relative to \(\mu_t\) differs in Hilbert–Schmidt norm by \(o(1)\) from \(\mathbf1_{C_t}\otimes\mathbf1_{C_t}\), where \(C_t=\{s>0,\ \max_i|\sqrt t\,u_i|\le\sqrt{2L}\}\). Indeed both have bounded support in the scaled coordinates for fixed \(L,\delta\), the Jacobian and output density are bounded away from zero there, and the cutoff boundaries are Gaussian null. The squared Hilbert–Schmidt distance of that rank-one kernel from \(J\) is \(1-\mu_t(C_t)^2\). Take \(t\to\infty\), then \(\delta\downarrow0\), then \(L\to\infty\). Every error tends to zero. This finishes the hand argument.

## Limits

**CHECKED**. For independent coordinates with different tilts, use the same axis number on each coordinate with independent conditional angles. On each tensor sector split into constants and mean-zero factors, select one active factor. For each axis the product projection is bounded by its projection on that factor tensored with identities. The summed gap is therefore at least \(\inf_t g(t)\), independent of product size. The same reasoning with a common random axis and independent angles gives the explicit 200 for the averaged product loss. Correlated coordinates need a new argument. The proof does not establish a rate for \(\epsilon\to0\).

[Lean source](../work/Three.lean) and [output](../work/three-01.log) check only the rotation, chord and norm-comparison algebra. The large-tilt proof has had no independent external review.

## Tried on

- **CHECKED · SU(2) Wilson conditional blocks (2026-12-28).** Choose links with no common plaquette on a periodic box of sides at least three. Conditional on all other links their laws factor. A link \(U\) occurs through \(\exp(\beta\mathrm{Re}(UB))\) for a quaternion sum \(B\) of oriented return paths, absorbing inverses by conjugation. Right multiply by \(B/|B|\) when nonzero. The law is exactly \(\mu_{\beta |B|}\) and left circles are unchanged. The comparison above therefore applies conditionally to the whole block. The third direction repairs a genuine failure for a prescribed pair on unrestricted tests. For a gauge-invariant test the loss averaged over the Wilson exterior is independent of the chosen axis by simultaneous conjugation. Thus even one fixed axis gives the multiplier 200 **after that average**. See [the symmetry argument](../work/transfer.md). This conclusion is not pointwise in the exterior.
- **ARGUED · Mass gap.** Test for a remaining dependence on the conditioning exterior in [the transfer variance](../work/transfer.md). A nonconstant exterior function costs zero under all these redraws. A global estimate remains open. Changing an auxiliary redraw speed would leave physical transfer eigenvalues unchanged.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Compared the class divergence to the simultaneous conditional squared scalar change, then integrated along the true field diffusion. Outcome: PROVED (35)–(41) on all time intervals. The endpoint error telescopes. A spatial reading before diffusion is blind to the update. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
