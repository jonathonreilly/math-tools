# Verification notes

**CHECKED.** In this folder the four Lean sources use only Init. Closed numerical inequalities use kernel reduction. Five symbolic integer identities use grind with kernel-checked proofs. There are no admitted proofs, native decision procedures or imported research developments. The interval log contains the π comparison and all 23 subinterval checks. The coupling log covers 17 checks of coefficient signs and exceptional zeros. The short checks cover seven arithmetic claims. The stopping log covers nine more statements. The five symbolic proofs report propext, Classical.choice and Quot.sound. The other 52 declarations report no axioms. Version 4.33.1 was run directly, one job at a time, memory setting 620 MB. A preflight timing wrapper attempted an unavailable system-clock query after the first check. Its log is retained. The final commands used portable timing and all four exited successfully.

From the batch root, with Lean 4.33.1 on the executable search path, the commands are

~~~sh
lean -j1 -M620 -T50000000 work/Nesting.lean
lean -j1 -M620 -T50000000 work/Checks.lean
lean -j1 -M620 -T50000000 work/Coupling.lean
lean -j1 -M620 -T50000000 work/Stopping.lean
~~~

**Scope.** The formal scope is arithmetic. The following derivation, the meaning of the computations over the reals and all applications to geometry or operators are written mathematics. No complete preprint or Wilson estimate was formalized here.

## Family 354 · an independent lower quadrature

**PROVED in the paper.** See [the flux calculation](../../../tools/nested-slice-flux.md) and [one-sided interpolation](../../../tools/profile-chords.md). Write $a_0=1/\pi$, $b_0=1-a_0$, $\lambda=.98$, $\ell=.28$, $D=\sqrt{48}/7$, $\rho(k)=2k/(k+\sqrt{k^2+4/\pi})$, $t=\rho(1/h)$,
\[
 W(z)=\frac{z(.96-.98z^2)}{(1-z^2)^{3/2}}\qquad(0\le z\le D).
\]
The target baseline plus one is
\[
 \lambda h/\pi+\ell t+\int_0^D W(z)\min\{\pi(z/h)^2,z/h,\rho(z/h)\}\,dz.
\]
The source replaces part of the integral by a cubic and bounds its Taylor error. The [kernel file](../../../work/openai/b23/Nesting.lean) uses a different lower approximation. It takes the subdivision points in $h$ from Appendix B. It uses none of the reported function values or interpolation margins as input bounds.

**CHECKED by hand.** Substitute $k=z/h$. The inverse relation $k=\rho/\sqrt{\pi(1-\rho)}$ has strictly increasing, convex right side on $[0,1)$. Hence $\rho$ is increasing and concave. The active branches switch at $a_0$ and $b_0$. Put $x=h a_0$ and $y=\min(D,h b_0)$. Here $0<x\le y\le D$ since $h\le2.25$. Write $d(z)=\sqrt{1-z^2}$ and $J_j(z)=\int_0^z X^jW(X)\,dX$. Differentiating and checking the value at zero gives
\[
\begin{aligned}
 J_0 &=1-\lambda d-(1-\lambda)/d,\\
 J_1 &=(1-\lambda/2)\arcsin z-\lambda zd/2-(1-\lambda)z/d,\\
 J_2 &=\lambda[2(1-d)-z^2d]/3-(1-\lambda)[z^2/d-2(1-d)].
\end{aligned}
\]
The first two branches contribute $\pi J_2(x)/h^2+(J_1(y)-J_1(x))/h$. When $y<D$, split $[y,D]$ into twelve equal intervals $[a,b]$. On each write $v=\rho(a/h)$, $w=\rho(b/h)$ and $\Delta J_j=J_j(b)-J_j(a)$. The integral over this interval is at least
\[
 v\Delta J_0+(w-v)(\Delta J_1-a\Delta J_0)/(b-a).
\]
Indeed the chord lies below the concave inverse and $W\ge0$. All increments here are nonnegative, in particular the centered first moment. This avoids subtraction of an approximation error.

**CHECKED by hand.** For the gain take $u=\min(b_0,.96/h)$, $P=u+2ht/\pi-1$, $Q=2\sqrt{\pi+2h^2t}/\pi$, $C=\min(.134h^3,.36)$. Substituting $w=P-Qy$ leaves a strictly convex polynomial $\ell(P-w)^2/Q^2+Cw^3$ on $[0,P]$. The derivative equation gives $w_*=2P/(1+\sqrt{1+6CQ^2P/\ell})$. If $w_*>.21$, the polynomial value is higher than the constant-cap candidate $C(.21)^3$. If $P<.21$, the cap candidate exceeds the value at $P$. Otherwise take the smaller of the two values. This verifies the formula used by gain including endpoint cases.

**CHECKED by hand.** For curvature, $k\rho'(k)\le\rho(k)\le1$ implies $(d/dh)^2\rho(X/h)\le2/h^2$. The active quadratic and linear branches give the same bound since $6/\pi<2$ and $b_0<1$. Slopes jump downward at switches. The weights sum to $\ell+J_0(D)=1$. On the inner range the source's gain calculation bounds the second derivative above by $.4$ for every fixed optimizing parameter, with downward jumps at both caps. In particular on the active piece $0<w<.21$, use $0\le C'\le1.08$, $C''\le2.16$, $-.50<w'<.34$, $w''\le.8$ in the product rule. These are the branch estimates in Appendix B. The infimum inherits this upper bound by concavity after subtracting $.2h^2$. The fixed inner interval therefore admits $K=2.4$, since $2/1.02^2+.4<2.4$. Outside it use $K=2/a^2$ on $[a,b]$. The quadratic loss between knots is at most $K(b-a)^2/8$.

### How to audit the enclosures

**CHECKED.** An interval stores nonnegative integer endpoints in units of $10^{-16}$. Products and quotients round outward. Each denominator has its positive lower endpoint checked. Subtraction implements the positive part, which is exact on the intended real expressions. The moments are nonnegative integrals. The inner difference $z^2/d-2(1-d)=(1-d)^2/d$ is nonnegative. For the gain $P>0$ follows from $ht$ increasing, $t(1)>3/4$ and $u\ge16/27$. Also $w_*\le P$. In the final margin, a strictly positive lower bound on the positive part proves the same lower bound before clipping. Each square root is enclosed by explicit lower and upper square comparisons. Newton iteration only proposes the endpoints. The flag ok propagates those checks, the domain of the arctangent and the branch decision at $y=D$.

For $0\le x\le1$, successive terms of $\arctan x$ decrease in magnitude. The odd and even last indices 13 and 14 give enclosing sums. Each nested alternating tail is nonnegative, justifying truncated subtraction in the Horner recurrence. The identity $\pi=16\arctan(1/5)-4\arctan(1/239)$ follows by two tangent doublings, giving $5/12$ then $120/119$, and subtracting the angle with tangent $1/239$ to obtain tangent one in the first quadrant. The theorem pi_bounds checks the two integer enclosures. For arcsine use $w=z/(1+\sqrt{1-z^2})$, so $\arcsin z=4\arctan(w/(1+\sqrt{1+w^2}))$. This uses half-angle identities twice.

For each pair of adjacent knots in hundredths, passes compares the minimum of the two lower bounds on $B+1$ (adding $S$ only on intervals inside $[1.02,1.62]$) against $1+K(b-a)^2/8+9/100000$. All 23 comparisons pass. This certifies the finite arithmetic of the alternative lower quadrature. The analytical inequalities and verification of the hypotheses on the original surface remain outside Lean.

## Families 346 and 353 · other finite checks

**CHECKED.** In [Checks.lean](../../../work/openai/b23/Checks.lean), tube checks the cleared lower bounds on the paired determinant for all seven dimensions. Boundary evaluates the multiplier at one and at $15/16$ in dimension ten. Radial substitutes $a=2A=9$, $b=2B=7$, $d=7D=33$. The third component after clearing denominators requires
\[
 (77-d)a\cdot77+bd(77-d)=8d\cdot154 .
\]
Together with the analogous first two components and $d<77$ this is the stationary corner used in [the graph construction](../../../tools/cooperative-radial-box.md).

The remaining four theorems check the restart fraction and 22-step tail, the alternative moment parameters and 116-step tail, the four-axis numerical budget, and the Poisson-kernel example in [the transfer note](../../../work/openai/b23/transfer.md). The stopping and operator identities are hand proofs.

## Family 348 · exact signs at a degenerate matrix boundary

**PROVED in the papers.** The finite reduction for the two Weyl blocks is in the sources linked from [the matrix entry](../../../tools/bernstein-matrix.md). **CHECKED.** [Coupling.lean](Coupling.lean) evaluates the signs required by the scalar and matrix lemmas, including every exceptional zero in their tables. It does not use the reported numerical margins or their auxiliary scripts. The signs suffice for this step. The analytic reduction and the other numerical integrations in the manuscripts have separate obligations.

### Which integers are checked

**CHECKED by hand.** For a triangle with vertices $p,q,r$, set
\[
 T=2(X+Y+Z),\qquad (V,B)=2(pX+qY+rZ).
\]
For a degree-$N$ test on $(v,b)$ use the homogeneous polynomial $T^N P(V/T,B/T)$ with denominators cleared by a common positive multiplier. Each coefficient at $(i,j,N-i-j)$ is that multiplier times $2^N$ times a positive multinomial times the normalized Bernstein coefficient. Apply the same multiplier to all three entries of a matrix. The scalar rows use only two homogeneous variables and the same reasoning with endpoint interpolation. Here is the conversion, using the notation in the two manuscripts.

| Code | Polynomial before homogenization | Positive multiplier | Degree |
|---|---|---:|---:|
| k, kv, kb | $\kappa$, then its two first derivatives $\partial_v\kappa,\partial_b\kappa$ | 36 | 4, 3, 3 |
| theta, X in diagB | $\Theta,X_v$ | 64, 192 | 4, 4 |
| testA | $\mathcal A$ at $\sigma=1$ | $2880^2$ | 8 |
| testB | $\mathcal B$ including the arithmetic mean in its mixed entry | 8640 | 9 or 10 |
| testL | $L_v$ | 36 | 6 |
| testF | $F+12c\delta^2 L_b$ | $360\cdot4096$ | 9 |
| firstPair | $C_0$ and the cleared scalar determinant | $3200,3200^2$ | 2, 5 |
| lastFour | $G,H,-Z_*,64A^2u^2GH-Z_*^2$ | respectively $38400$ to powers $1,1,2,4$ | 4, 4, 8, 16 |

**CHECKED.** For example $36\kappa$ has mixed quadratic coefficient $36(60-316/9-43/2)=122$. In testB the diagonal uses $5\cdot1728$, while the mixed entry uses $3\cdot40\cdot72$. Its two factors before homogenizing are $25br_v+16vr_b$ and $K(\partial_2(36\kappa)(v,b)+\partial_2(36\kappa)(b,v))-72D$. Here $r_v=1+6v+v^2$, $K=4+v^2+b^2$, $D=158$. For the combined scalar test the intermediate e is $36(E_0+12\delta^2L_b)$. The code tests strict positivity of each nonexceptional scalar and both diagonals and determinant of each nonexceptional coefficient matrix. For each exception all entries must be zero. Zero locations use the ordering of the paper's triangles. The univariate checks cover $[0,1],[1,2]$ for $v$, then $[0,1],[0,1/16],[1/16,1]$ for $u$ according to the relevant row.

### Why one integer per polynomial suffices

**CHECKED by hand.** Use Kronecker substitution with $R=2^{224}$, $(X,Y,Z)=(R,R^{11},1)$. Since $i+j\le10$, all positions $i+11j$ are distinct and at most 110. On intervals use $(R,1)$, with positions up to 16. Adding $(R/2)\sum_{i=0}^{120}R^i$ lets signed coefficients be read independently by division and remainder provided each absolute value is strictly below $R/2$.

To see the size bound, use the sum of absolute coefficients, submultiplicative under multiplication. The linear forms $T,V,B$ each have norm at most 16. Divide all three by 16 temporarily, so the shifted variables have norm at most 2 and the deficit at most 4. Substituting these bounds and using absolute values in the displayed code gives the following loose upper bounds.

- k, kv, kb and theta are below $2^{18}$ each. Local X in diagB is below $2^{20}$. The two entries diagB and mixedB are below $2^{38}$.
- In testA, m is below $2^{14}$, pk, pl and p0 below $2^{24}$, and yy, aa, ab and g below $2^{26}$. All three final entries are below $2^{54}$. For testF, e is below $2^{29}$, so the result is also below $2^{54}$.

Restoring homogeneity costs at most $16^{10}$. In the interval code divide the two linear forms by 32. For lastFour the resulting a has norm below $2^{17}$ and g, h, l below $2^{19}$ each. Then w is below $2^{40}$ and the largest row below $2^{81}$. The firstPair polynomials satisfy this bound directly. Restoring the scale costs at most $32^{16}$. In every case the bound is below $2^{223}$, so the biased integers are nonnegative without carries or borrows across digits. This reasoning connects the kernel's integer tests to polynomial inequalities.

**CHECKED · Failed route.** An initial one-triangle trial passed. The first complete transcription failed on three triangles. I had missed the degree-nine contribution $r_v K v X_v$ of the diagonal and homogenized the mixed and lower-degree terms incorrectly. That file's failed declarations were discarded. The degrees in the [final source](Coupling.lean) agree across all three entries before the shared degree elevation. All 17 corrected declarations in the final log are axiom-free.
## Family 346 · stopped endpoint comparison

**CHECKED.** [Stopping.lean](../../../work/openai/b23/Stopping.lean) checks algebra behind [the new comparison](../../../tools/stopped-pairing.md) over integers. If the two masses of a prefix are $a,b$ and the conditional factors are $p,q$, update clears the denominators of the contrast jump. The total identity supplies its $1-x^2$ factor. The centered identity is the algebra for orthogonality after averaging. The remainders compare $1-\sqrt{1-x^2}$ to $x^2$ and $x^2/2$ with denominators cleared. For the upper conditional factor, localCap gives
\[
 32-27(1-u)(1+u)^2=(3u-1)^2(3u+5)\qquad(0\le u\le1).
\]
The last four declarations cover the odds threshold, total cost, translation budget and Poisson example. The initial arithmetic had only the single-pair likelihood range. I strengthened the final check to the eighth power since the swapped likelihood involves two copies. The martingale, trace identities, inequalities over the reals and use of the library’s two-axes bound are outside Lean.
