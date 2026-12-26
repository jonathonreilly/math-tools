---
name: Crossed singlet projection with a polynomial certificate
does: Replace a tensor contraction by one crossed scalar block and certify shifted hypergeometric sums exactly.
use_when: A four-point expression has an orthogonal singlet channel and several contiguous scalar subblocks.
kind: computation-to-proof
field: Conformal field theory
status: conditional
checked: CHECKED by scan author by reducing both Appendix D examples to polynomial identities and checking those identities in Lean 4.37.1.
source: https://arxiv.org/pdf/2612.40498v1 §4.2 equations (4.9)–(4.13), PDF pp. 16–17 and Appendix D, PDF pp. 46–47
found: 2026-12-26
---

## Statement

PROVED conditional projection. Let $B_\alpha(z)=\sum_p D_p f_{\alpha p}(z)$ on a common branch domain, with nondegenerate invariant bilinear contraction, $\langle D_N,D_p\rangle=\delta_{Np}$ for a singlet $D_N$, and isometric involution $P$ exchanging slots 3 and 4. Suppose
\[
 PB_\alpha(z)=(1-z)^{-2h}\eta_\alpha B_\alpha(z/(z-1))
\]
with fixed phase $\eta_\alpha$. Then the contraction with $PD_N$ equals $(1-z)^{-2h}\eta_\alpha f_{\alpha N}(z/(z-1))$.

PROVED technique of Appendix D. Write $F_{rs}={}_2F_1(a+r,b+s;c;z)$, $a,b,c\notin\mathbb Z_{\le0}$, $r,s$ nonnegative integers. A finite combination $\sum C_{rs}F_{rs}=F_{00}$ as analytic germs at zero holds iff
\[
 \sum C_{rs}{(a+n)_r(b+n)_s\over (a)_r(b)_s}=1
\]
as a polynomial in $n$, where $(a)_r=\prod_{i=0}^{r-1}(a+i)$.

## Why it works

Move the involution to the block and use orthogonality. For the second test divide the Taylor coefficient at $n$ by its unshifted nonzero value and exchange the lengths in the rising factorials. An identity at all nonnegative integers is polynomial equality. This avoids fitting enough terms to guess a function.

CHECKED. At $(a,b,c)=(-3,-4,4)/5$ the coefficients at $(0,2),(1,1),(2,0)$ are $1,1,-1$. At $(-6,-8,3)/5$ the coefficients at $(r,3-r)$ in increasing order are $-1,27/7,-2,1/7$. [Lean](../work/2026-12-25/b08/Contiguous.lean) verifies the two polynomial identities after setting $x=5n$ and clearing factors 12 and 336. Receipt.

## Limits

No kernel check of the reduction to polynomials or of the crossing assumption. If channels mix under crossing, keep the crossing matrix. For a non-self-dual representation the paper proposes the crossed formula without the metric proof. The general higher-twist correspondence remains a proposal.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, worked locally. On dimension labels set $(\mathcal D f)_n=(f_{n-1}-f_{n+1})/n$. The normalized one-face Wilson moments $q_n=I_n(\beta)/I_1(\beta)$ satisfy $(\mathcal D q)_n=2q_n/\beta$ for $n\ge2$ by shifting the series. For an interacting lattice the [hand derivation](../work/2026-12-25/b08/wilson-packets.md) uses [joint tails](plaquette-moments.md) to bound the absolute product of differenced normalized characters by $(8/\beta)^{\sum r_p}$ in expectation, for distinct marked faces, orders $r_p\ge1$, dimensions $n_p>r_p$. The first test for a pressure expansion is its coefficient with no differences. An order-one remainder there defeats this approach. The expansion is open.
