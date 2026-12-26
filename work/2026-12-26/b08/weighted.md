# A rare switch can certify high purity

**CHECKED by hand, with separate Lean arithmetic below.** This is an extension of the library's [replica switch](../../../tools/replica-switch.md). The [two-loop coupling](../../../tools/two-loop-coupling.md) motivated keeping separate valid exchanges, and the [capped test](../../../tools/capped-intersections.md) motivated comparing two conditional samples. The spin paper does not state this Wilson test. The calculation works for any suitable positive kernel. Its entire selective burden is the variance estimate in the target family.

## From a switch to the required trace

Take an even length \(D=2m\), a symmetric strictly positive integral kernel \(T\) on a probability space, and \(B=T^m\) a finite square-integrable kernel. Assume the path-integral formulas hold, with powers formed by integration. Let \(Z=\operatorname{Tr}T^D=\int B(x,y)^2\,dx\,dy\). Take two independent periodic paths. Observe \(z=(x,x',y,y')\), the two starts and the two midpoints. Their density is
\[
 a(z)=B(x,y)^2B(x',y')^2/Z^2 .
\]
Exchange \(y,y'\) by \(\tau\) and write \(b=a\circ\tau\). The four factors in \(\sqrt{ab}\) follow a closed four-cycle. Thus
\[
 R=\int\sqrt{ab}=\operatorname{Tr}T^{2D}/Z^2.
\]
The reference here is the product measure, which is invariant under this exchange.

If \(W\ge0\) on paths has mean \(\mu>0\), \(w=E[W\mid z]\), \(aw\) invariant and \(v=\operatorname{Var}(w)/\mu^2<\infty\), then
\[
 -\log R\le\log(1+v)\le v .
\]
Indeed put \(s=aw/\mu,\ h=2ab/(a+b)\). Symmetry gives \(\int s^2/h=\int s^2/a=1+v\), so \(1\le(1+v)\int h\) and \(h\le\sqrt{ab}\). Equivalently, complete a square on each output pair. Write the two conditional weights as \(bc,ac\) with a common \(c\) because \(aw=b(w\circ\tau)\). The difference
\[
 a(bc)^2+b(ac)^2-2t[a(bc)+b(ac)]+2t^2h
 =ab[(a+b)c-2t]^2/(a+b)
\]
is nonnegative. This also verifies the factors of two.

**CHECKED scope.** If arbitrary endpoint weights are allowed, choosing \(s=h/\int h\) attains the harmonic bound. By Cauchy \(R^2\le\int h\) since \(\int(a+b)/2=1\). Thus merely optimizing over every such weight gives a problem comparable to the starting one. The proposal is to estimate a **specific local path weight** using separated slabs.

For each rectangle of the [four-step trace calculation](../../../work/2026-12-26/b08/transfer.md), use its own \(T\) and the same coupling. If \(\sum_{j=0}^3 2^{3-j}v_j\le1/100\), then the torus defect is at most \(1/100\). In particular each \(v_j\le1/1500\) suffices. One can choose even physical multiplier \(r\) on S1b, so even \(D=rL^k\) is compatible with that sufficient route. This is a restriction on the search. No implication from an arbitrary odd seed to this test is assumed.

## A weight with no signed colors

**CHECKED in the path model.** In each half of the circle choose a bond. Interchange the two paths on the arc between the bonds containing the midpoint and excluding the start. Write \(u,u'\) for the left slices of a cut and \(v,v'\) for the right slices. The ratio on this cut is
\[
 r=\frac{T(u,v')T(u',v)}{T(u,v)T(u',v')}.
\]
Only the two cut factors change. With \(g(r)=\min(1,r)\), set \(W=g(r_1)g(r_2)\). At the reversed configuration both ratios invert, the original density picks up \(r_1r_2\), and \(g(r)=r g(1/r)\). Thus the weighted density is exactly invariant and the observed exchange is the one above. Positive mixtures over predetermined cuts preserve invariance. If the kernel factors by independent coordinate one can multiply the \(g\)'s coordinate by coordinate instead. Choosing a cut after seeing the paths requires an invariant selection rule or a separate balance proof.

**ARGUED Wilson implementation.** In temporal slicing, integrate the temporal links on a bond, assigning half of each neighboring spatial plaquette action to that bond. This gives a strictly positive symmetric kernel on spatial link configurations with product Haar reference. Symmetry follows by reversing time and inverting the temporal links. The above switch uses this integrated kernel. It avoids the single fixed-color sign problem but may be very expensive. Blocking several time steps exactly before choosing the cuts preserves positivity. The same calculation then applies provided the boundaries and cut locations survive the blocking. For a proof on the team's construction the precise transfer identification and uniform estimate still need verification there.

The quantity to estimate is
\[
 1+v=\frac{E[W_1W_2]}{(EW)^2},
\]
where two independent pairs of bridges are sampled conditional on **all four** of the same endpoints. Only \(W_1,W_2\) are conditionally independent. An unconditioned second moment on one copy is an upper bound that can be useless. For fixed endpoints the half paths themselves separate. One can begin with the response of the two cut weights to a boundary change. A nonconstant endpoint test \(F\) gives the fast rejection bound \(v\ge\operatorname{Cov}(W,F)^2/(\mu^2\operatorname{Var}F)\) by conditioning and Cauchy. Try a bounded contrast of traced winding loops on the two endpoint pairings. Reject this choice of weight if it already spends the budget. Uniform upper estimates must also control the remaining modes.

## A positive example with a rare switch

**CHECKED.** Take the two-state Markov kernel \(T_{ij}=(1+ij/2)/2\) on \(i,j=\pm1\), here using counting measure, and twenty independent coordinates. Let \(D=82\), with two arcs of 41 steps. Place each cut at the central step of its arc, twenty steps from either observed end. Use one acceptance factor per cut and coordinate, forty factors.

For a single coordinate under stationary one-step sampling in the two replicas, the mean acceptance is \(3/4\). The left spins agree half the time, giving acceptance one. If they differ, the two right-end product laws have probabilities \(9/16,1/16\) exchanged at the two unequal outcomes and coincide elsewhere. Their overlap is \(1/2\).

On a bridge from \(x\) to \(y\) of length 41, the density of the middle step \((i,j)\) relative to stationary sampling is
\[
 \frac{(1+xi\,2^{-20})(1+jy\,2^{-20})}{1+xy\,2^{-41}} .
\]
This follows by multiplying the two twenty-step transitions and dividing by the forty-one-step transition. With \(u=10^{-6}\), two replicas put the relative density between
\(L=(1-u)^4/(1+u)^2\) and \(U=(1+u)^4/(1-u)^2\).
Conditionally on the observed ends the forty factors are independent. Therefore
\[
 (3L/4)^{40}\le w\le(3U/4)^{40}<1/90000,\qquad
 1+v\le\sup w/\inf w\le ((1+u)/(1-u))^{240}<1501/1500 .
\]
The last strict bound also follows from the non-strict integer check below since equality would force an even integer to equal an odd integer. The small success probability alone would give a poor lower bound on \(R\). The relative variance certifies the budget. As an independent calculation the one-coordinate eigenvalues are 1 and \(1/2\), hence \(R=[(1+2^{-164})/(1+2^{-82})^2]^{20}\). The same threshold holds directly.

## A negative comparison

**CHECKED by hand.** On the circle with Haar probability take the convolution kernel \((1-r^2)/(1-2r\cos\theta+r^2)\), \(r=2^{-1/D}\). Its Fourier eigenvalues are \(r^{|n|}\) by geometric series. The traces at \(D,2D\) are 3 and \(5/3\), so \(R=5/27\). Every admissible weight therefore has \(v\ge22/5\). This is a toy family, not the four-dimensional abelian Wilson theory. It shows that positivity, time reversal and an exact switch by themselves cannot ensure low variance.

**ARGUED.** I would test the [hidden pairing response](../../../work/2026-12-26/b08/response.md) first, then this weighted comparison before attempting thousands of capped stages. It already has a legal switch and a direct observable on even rectangles. What remains is a bound on a relative fluctuation after conditioning. A proof using only a common kernel symmetry could not clear the negative comparison. Neither example supplies the missing SU(2) estimate.

## Verification scope

**CHECKED.** [Switch.lean](../../../work/2026-12-26/b08/Switch.lean) and switch.log use Lean 4.33.1, one thread, a 700 MB cap and Init. The kernel checks both polynomial identities, the sum of rectangle weights, the bounds on powers of two, the two exact numerical inequalities with denominators cleared, and the independent eigenvalue comparison. The probability, operator and continuum arguments were not formalized. The two earlier switch logs record memory-limit failures with broader imports.
