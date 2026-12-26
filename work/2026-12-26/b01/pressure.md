# A two-step test for the Wilson pressure target

**ARGUED · Priority.** Test the [source derivative](../../../tools/pinned-contact.md) on conditional densities and the [density-drop estimate](../../../tools/density-drop.md) on longer reveals of the same boundary. The former is from [the hard-wall paper, §4](https://hexagonmath.org/2612.08341v1). The latter is from [empirical transport, §3](https://hexagonmath.org/2612.08347v1). The transfer is mine. The library's existing `slice-affinity.md` supplies the rectangular setup, rederived below. No inequality for Wilson conditional scores is assumed to be true. This test does not move a gap endpoint.

## The input to test

Use the same β on each torus. Starting from an even $D\ge4$, double one axis at a time, obtaining partition functions $Z_0,\ldots,Z_4$ from the cube of side D up to the cube of side 2D. For each current axis use the symmetric positive pointwise kernel K across a half-period. For the Wilson action fix the spatial links of two endpoint slices, integrate all interior and connecting links with probability Haar, count endpoint spatial plaquettes at half weight, and include all other slab plaquettes at full weight. Time reflection exchanges the endpoints. Gluing counts each plaquette once. Thus with $\lambda$ the product probability on one slice, at step j,
$$Z_{j-1}=\int K(u,v)^2d\lambda(u)d\lambda(v),\qquad Z_j=\operatorname{Tr}(K^4).$$
The latter is an integral over a cycle of four endpoints. Define $m(u)=\int K(u,v)^2d\lambda(v)/Z_{j-1}$. Draw two independent starting slices $u,u'$ with density m. Let P and Q be the probability laws on the far slice with densities proportional to $K(u,\cdot)^2,K(u',\cdot)^2$, respectively.

Fix a common finite list of observations revealing the far slice (individual coordinates or blocks suffice). Take history through i steps to be $\mathcal F_i$, starting with trivial $\mathcal F_0$, and set $r_i=dP_i/dQ_i$ for the restricted laws. Put
$$A_i=E_Q\sqrt{r_i},\quad
b_i=1-E_Q[\sqrt{r_{i+1}/r_i}\mid\mathcal F_i],\quad
f_i=Q(r_{i+2}<r_i/4\mid\mathcal F_i).$$
Repeat the last history to define $r_{n+1}=r_n$ after n observations. The proposed sufficient test is to bound nonnegative predictable $g_i$ such that
$$b_i\le g_i+f_i/64,\qquad
G=E_{u,u'}\sum_{i=0}^{n-1} E_Q[\sqrt{r_i}\,g_i]\le1/5000$$
on each of the four rectangles. For instance, charge a history entirely to a drop when the next conditional discrepancy is small enough relative to the chance of a large two-step drop. Else retain an independent bound on that discrepancy. Defining g as the exact uncovered part would merely repackage the unknown.

## CHECKED · Why this would suffice

1. Write $B=E_{u,u'}(1-A_n)$ and F for the same weighted sum as G with f in place of g. The telescoping sum with b in place of g equals B. Conditional mean one of $r_{i+2}/r_i$ gives
   $$E_Q\!\left[\sqrt{r_i}\left(1-\sqrt{r_{i+2}/r_i}\right)^2\right]=2(A_i-A_{i+2}).$$
   On a drop the squared term is at least $1/4$. Each one-step difference occurs at most twice, so $F\le16 B$. This is the transport density argument with Q as reference. It uses no independence of observations. Hence $B\le G+B/4\le1/5000+B/4$, or $B\le1/3750$.
2. Squaring the row affinity and averaging cancels both normalizers. The four factors around the cycle give $R=Z_j/Z_{j-1}^2=E_{u,u'}A_n^2$. Thus $1-R\le2B\le1/1875$. For $L_j=-\log R$ use $0\le L_j\le(1-R)/R\le1/1874$.
3. Exact cancellation gives
   $$16\log Z_0-\log Z_4=8L_1+4L_2+2L_3+L_4\le15/1874<1/100.$$
   These budgets are choices for this test. Even sides cover only that subfamily. The physical upper side must still be fixed before the cutoffs in the selected construction.

[Lean](../../../work/2026-12-26/b01/Affinity.lean) checks the scalar drop inequality, absorption, axis arithmetic given $L R\le1-R$, and final weighted sum over linearly ordered commutative rings. See the kernel log. The integration, logarithm, Wilson gluing and continuum interpretation are outside this certificate. The first attempt lacked two nonlinear sign witnesses.

## CHECKED · An observable sufficient for the g term

Use a common finite slab realization for the two squared kernels by duplicating the interiors. At fixed history interpolate the two unnormalized joint densities $W_0,W_1$ of the remaining variables by $W_t=W_0^{1-t}W_1^t$. They are smooth and positive on compact finite products. Put $S=\log(W_1/W_0)$ and let $p_t$ be the conditional density of the next observation Y. For coordinate reveals the normalized derivative is
$$\partial_t\log p_t(y)=E_t[S\mid\mathcal F_i,Y=y]-E_t[S\mid\mathcal F_i].$$
This follows directly by differentiating the pinned and unpinned integrals. The terms in S common to both boundary choices cancel. Integrate the derivative of $\sqrt{p_t}$, then apply Cauchy–Schwarz in t. One may use
$$b_i\le J_i=\tfrac18\int_0^1\operatorname{Var}_t(E_t[S\mid\mathcal F_i,Y]\mid\mathcal F_i)\,dt.$$
Consequently $g_i=(J_i-f_i/64)_+$ works algebraically. The task is to estimate this expression uniformly. The variance of the entire S is a looser quantity that can pay for a whole boundary. Conditioning at the next observation is essential for this proposal. The Gaussian paper's monotone coupling does not transfer automatically to group-valued links.

**ARGUED · First test.** Take one block at fixed physical resolution and isolate the conditional difference of the two expectations in the last display. Estimate its second moment retaining the boundary source increment on exceptional exteriors. Reject a bound proportional to the number of microscopic plaquettes unless a matching cancellation or summable small factor is proved. Run the same argument on weak U(1). A group-blind closing estimate needs a missing hypothesis. The [cube result](../../../work/2026-12-26/b01/cube.md) shows why simply inverting all pair responses to perform this subtraction fails.

## CHECKED · What short observations miss

Inspired by [endpoint joinings](../../../tools/endpoint-joinings.md), let u and v be n-bit strings, n at least two, with uniform reference and let $c(u)=(-1)^{\sum u_j}$. Use
$$K(u,v)=\sqrt{1+\tfrac12 c(u)c(v)}.$$
It is pointwise positive, symmetric and positive semidefinite, being a positive linear combination of the constant and parity rank-one kernels. The row norm is one. Every proper coordinate marginal is uniform. For opposite parities of the two starts the final likelihood ratio is either $1/3$ or 3. There are no quarter-drops, yet the final affinity is $\sqrt3/2$. Equal parities give affinity one. Hence $R=(1+3/4)/2=7/8$. Even all proper coordinate comparisons plus the absence of drops fail to certify the input. This example tests logical sufficiency only. It has no asserted Wilson local specification.

**ARGUED · Scope.** The budget for G is open. No comparison proves this new hypothesis strictly weaker than the existing pressure requirement. The gain here is a way to test a candidate bound and a counterexample to omitting its final conditional comparisons.
