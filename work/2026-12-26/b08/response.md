# Testing a Wilson cut with a hidden pairing

**CHECKED finite reduction by hand. ARGUED research target.** This is my extension of the [weighted switch](../../../work/2026-12-26/b08/weighted.md), prompted by the oriented switching and two-mark estimates of [2612.08195, §3.5 and §5](https://hexagonmath.org/pdf/2612.08195v1#page=44). That paper treats spin systems. The following interpolation and the Wilson question are mine. There is no estimate here at weak Wilson coupling.

## The question to try first

For each of the four shapes in the [trace calculation](transfer.md), take two independent ordinary periodic Wilson samples at the same coupling. Keep the spatial links on slices \(0,m\) with \(D=2m\) in the direction being doubled. Call these ends \(z=(x_1,x_2,y_1,y_2)\), of law \(Q\). For a fixed interpolation parameter \(t\in[0,1/2]\), resample two half paths between the ends, allowing a hidden sign \(\sigma\) to choose the pairing. Define \(A\) as the change in the log weight when a single internal time cut is crossed instead of straight. The exact sampling law is below. The proposed task is to prove
\[
 L=\int_0^{1/2}\!\sqrt{E_{z\sim Q}\{\operatorname{Cov}_{z,t}(\sigma,A)^2\}}\,dt
 \ \le\ 1/\sqrt{3002}.
\]
The covariance is taken **inside** the conditional law. Square before averaging over ends. Take the square root before integrating in \(t\). Each of these choices matters. This is a sufficient allocation per shape. Missing it rejects that allocation for this test, without excluding a small total defect.

## Half paths and the price

**CHECKED.** Use a positive symmetric continuous transfer kernel on a compact state space with probability reference, or a finite transfer matrix with counting measure. Put \(B=T^m\). Integration of each of the two arcs of a periodic path shows
\[
 P(z)=B(x_1,y_1)B(x_2,y_2),\qquad Q(dz)=P(z)^2\,dz/Z^2,\quad Z=\operatorname{Tr}T^D .
\]
Write \(\tau z=(x_1,x_2,y_2,y_1)\). A weight \(k_t(z,h)>0\) for an ordered pair of half paths, integrated over their hidden variables \(h\), gives \(K_t(z)\). We need \(K_0=P\) and \(K_{1/2}=K_{1/2}\circ\tau\). Choose sign and paths **jointly** with respective densities \(k_t(z,h),k_t(\tau z,h)\), divided by \(K_t(z)+K_t(\tau z)\). For either branch \(A=\partial_t\log k_t\) in that branch. All derivatives here are under finite-volume integrals of smooth bounded functions.

Set \(b_t=E_{z,t}\sigma\). Differentiation gives
\[
 \partial_t b_t = c_t = \operatorname{Cov}_{z,t}(\sigma,A).
\]
Indeed for branch masses \(p,q\) and unnormalized integrals \(u,v\) of their scores, both sides are \(2(qu-pv)/(p+q)^2\). An additive term depending only on \(z,t\) cancels exactly. This removes the mean action common to the two pairings. A fluctuating area term can still cost a great deal.

For \(d_t=\sqrt2 b_t/\sqrt{1+b_t^2}\) one has \(d_{1/2}=0,\ d_0=(P-P\circ\tau)/\sqrt{P^2+(P\circ\tau)^2}\). Symmetrize the integral of \(d_0^2\) under the involution. The denominator cancels, giving
\[
 \|d_0\|_{L^2(Q)}^2
 =\frac1{2Z^2}\int(P-P\circ\tau)^2
 =1-\frac{\operatorname{Tr}T^{2D}}{Z^2}=1-R.
\]
The four factors of \(P(P\circ\tau)\) form one closed path of length \(2D\). This counts every spectral multiplicity. The triangle inequality applied to the integrated derivative now gives
\[
 \sqrt{1-R}
 \le\int_0^{1/2}\left\|\frac{\sqrt2 c_t}{(1+b_t^2)^{3/2}}\right\|_2\,dt
 \le\sqrt2 L.
\]
Thus \(L^2\le1/3002\) implies \(1-R\le1/1501\), hence \(-\log R\le(1-R)/R\le1/1500\). The four prices with weights \(8,4,2,1\) sum to at most \(1/100\). More generally sum the prices \(2L_j^2/(1-2L_j^2)\) with those weights when the denominators are positive. No exponential moment of a whole seam has to be small in this argument.

## The actual Wilson observable

**CHECKED finite integral.** Use one factor \(\exp(\beta(\tfrac12\operatorname{Re}\operatorname{tr}U_p-1))\) for each geometric plaquette and normalized Haar measure for every positive link. Assign half of each spatial plaquette exponent to each adjacent time step. For a spatial edge \(e=(x,y)\), let \(u_e,v_e\) be its links on the two sides of one step, and \(h_x,h_y\) its endpoint links pointing forward in time. Write
\[
 a_e=h_x^{-1}u_e h_y,\qquad b_e=v_e,\qquad
 \langle a,b\rangle=\tfrac12\operatorname{Re}\operatorname{tr}(a b^{-1}).
\]
Cyclic permutation in the trace gives the time plaquette exponent \(\beta(\langle a_e,b_e\rangle-1)\). Integration in the \(h\)'s gives a strictly positive continuous one-step kernel. Inverting them and reversing the two slices proves symmetry. Multiplying kernels around a circle counts every plaquette once. At the even lengths used here, grouping into two square-integrable halves gives the trace identities directly.

In each half path of the ordered pair use the same internal bond, leaving \(a,b\ge1\) ordinary time steps on the two sides, \(a+b+1=m\). At that bond only, denoting the two replicas by subscripts, replace the two straight inner products per edge by
\[
 (1-t)(\langle a_1,b_1\rangle+\langle a_2,b_2\rangle)
 +t(\langle a_1,b_2\rangle+\langle a_2,b_1\rangle).
\]
Keep both temporal-link fields in the integrals. All spatial factors are unchanged. At \(t=1/2\) exchange the two complete tails starting at the right slice. This interchanges the two pairings and preserves the weighted integrand and Haar product. At general \(t\) the same exchange replaces \(t\) by \(1-t\). Thus the required symmetry holds even though separate old gauge symmetries need not hold at intermediate parameters. In real quaternion coordinates the local score is
\[
 A=-\beta\sum_{e\text{ on the cut}}\langle a_{1,e}-a_{2,e},b_{1,e}-b_{2,e}\rangle .
\]
Here the pairing extends bilinearly from unit quaternions. Its magnitude per edge is bounded by \(4\beta\), which alone is useless for a uniform estimate. Averaging gauge frames in the log of the old weight would give a different quantity. Interpolating after link integration is also a different test.

**CHECKED at zero.** At \(t=0\) within either fixed pairing, a gauge transformation by the central element \(-I\) at one right endpoint in one copy flips that copy's transported edge and right edge together. The other copy is unchanged. The straight conditional law is invariant since the vertex is internal. Each crossed inner product therefore has zero conditional mean. This removes those terms only at zero. The remaining change in the straight plaquette sum between pairings need not vanish. The circle also has this sign symmetry.

## A rejection test independent of a mixing ansatz

**CHECKED.** For a bounded nonconstant spatial Wilson loop trace \(f\), for example a trace winding around a spatial period, try
\(F(z)=(f(x_1)-f(x_2))(f(y_1)-f(y_2))\).
It changes sign under \(\tau\). When \(\|F\|_{L^2(Q)}>0\),
\[
 L\ge \int_0^{1/2}\frac{|E_Q F c_t|}{\|F\|_{L^2(Q)}}\,dt.
\]
A certified excess over \(1/\sqrt{3002}\) rules out the proposed common allocation. Success on this projection alone says nothing about other observables. For an exact conditional estimator of \(c_t\), use \((\sigma_1-\sigma_2)(A_1-A_2)/2\) from two independent conditional draws. To estimate \(c_t^2\) multiply two independent such estimates at the **same** ends and parameter. This is an identity, with no claim of easy sampling or small variance.

**ARGUED.** First seek a bound on the difference in the two conditional mean scores, allowing sharp peaks in \(t\). A proof would have to distinguish the nonabelian dynamics and control all spatial modes on a fixed physical box. No simulation or bound on the four-dimensional SU(2) response has been performed. The [finite gauge calculations](../../../work/2026-12-26/b08/finite.md) test the method in two dimensions by conditioning on a sum of two scores. As a check, the circle convolution in [weighted.md](weighted.md) forces \(L^2\ge11/27\) for any admissible interpolation, since \(R=5/27\). It is a counterexample to a symmetry-only inference, not a computation of four-dimensional compact U(1).

## Why the order of integration matters

**CHECKED by hand.** For even \(D=2m\ge6\) set \(\rho=2^{-12/D}\) and take the binary kernel on signs with counting measure
\[
 T(i,j)=(1+\rho ij)/2=e^{Jij}/(2\cosh J),\qquad J=\operatorname{arctanh}\rho.
\]
Thus \(J\to\infty\), the step eigenvalue tends to one, and \(q=\rho^m=1/64\) stays fixed. Use the same interpolation on one pair of transitions, replacing dot products by multiplication of signs and \(\beta\) by \(J\). Put \(a,b\) ordinary steps on either side, as equal as possible.

For spins \(u_1,u_2\) and \(v_1,v_2\) across the cut, the two exponential weights before and after exchanging the right side differ only if \(u_1=-u_2,\ v_1=-v_2\). There they are \(e^{\pm 2J(1-2t)}\) in some order, omitting the common denominator. Summing with the ordinary steps gives
\[
 b_t(z)=\frac{\alpha(z)\sinh H}{\gamma(z)+\delta(z)\cosh H},\qquad
 H=2J(1-2t),\quad\gamma,\delta\ge0.
\]
Here \(\alpha\) sums \(u_1v_1\) over the opposite pairs with weights \(\prod_i T^a(x_i,u_i)T^b(v_i,y_i)\). Here \(\delta\) is their unsigned sum and \(\gamma\) is the remaining sum with its unchanged exponential. The weights for the remaining configurations are independent of \(t\). The numerator vanishes when either endpoint pair coincides. Swapping either pair changes its sign and preserves the denominator. Thus \(b_t=\xi(z)f(t)\) with \(\xi=x_1y_1\) when both pairs differ, zero otherwise. On this support \(f\) decreases from \(2q/(1+q^2)\) to zero. Indeed the derivative of \(\sinh H/(\gamma+\delta\cosh H)\) in \(H\) has numerator \(\gamma\cosh H+\delta>0\), and the initial sign follows from \(T^m(i,j)=(1+qij)/2\). The transformed \(d_t\) moves along the same direction. Consequently the first length bound is an equality.

The one-copy joint endpoint mass is \((1+qxy)^2/(4(1+q^2))\). Summing its square over the four possibilities gives
\[
 E_Q \xi^2=\frac{(1+q)^4+(1-q)^4}{8(1+q^2)^2},\qquad
 L^2=E_Q \xi^2 f(0)^2
 =\frac{q^2(1+6q^2+q^4)}{(1+q^2)^4}<\frac1{3002}.
\]
Independently, the eigenvalues \(1,\rho\) give \(1-R=2q^2/(1+q^2)^2\), also obtained from the displayed endpoint law and \(d_0^2\).

For any fixed \(0<t<1/2\), \(f(t)\to0\). In fact \(|\alpha|\le1\) while \(\gamma\ge c e^{2J}\) for a uniform \(c>0\) at large \(D\). Keep the single configuration with all cut spins \(+1\), whose transition factors have a positive lower bound since \(\rho^a,\rho^b\to1/8\). For each \(0<s<1/2\), Cauchy now gives
\[
 \liminf_{D\to\infty}\int_0^{1/2}\|c_t\|_2^2\,dt
 \ \ge\ E_Q\xi^2 f(0)^2/s.
\]
Sending \(s\) down to zero proves divergence. Thus even on a model passing the desired trace test, the squared-speed shortcut can lose uniformity. The example has one spatial coordinate and supplies no control of a growing number of modes.

## Verification scope

**CHECKED.** [Response.lean](../../../work/2026-12-26/b08/Response.lean) with kernel log, Lean 4.33.1, Init, one thread and 700 MB cap. It verifies the branch-score numerator, its cancellation under a common shift, the scalar transformation identity, the finite weighted-sum expansion assuming the pointwise squared-bias identity, two binary polynomials and both numerical budgets. The involution, differentiation, integrals, scaling limit, gauge calculation and model-specific estimates are outside the kernel check.
