---
name: Uniform line holonomy by sharing an endpoint displacement
does: Bound the entire product density on a compact connected group using only second derivatives of the link log densities.
use_when: A word has private independent increments with arbitrary external fields and one needs both upper and lower density bounds.
kind: comparison
field: Compact Lie groups and probability
status: conditional
checked: CHECKED local derivation by two proofs of the curvature step and conditional integration, with scalar algebra in Frames.lean
source: https://arxiv.org/pdf/2612.36478 §3.3 pp. 10–16 for endpoint smoothing motivation only. Local extension of LIBRARY line-holonomy.md part 1 and line-holonomy-2026-12-26-b10.md
found: 2026-12-27
---

## Statement

**CHECKED local extension.** The paper does not assert this comparison. Use Haar probability on a compact connected Lie group. Given any fixed exterior, let $g_1,\ldots,g_n$ be independent with strictly positive $C^2$ densities $f_i$. For each $g$ choose $X$ with $\exp X=g$. Suppose for all $a,b$ in the group and $s\in\mathbb R$,
$$\frac{d^2}{ds^2}\log f_i(a\exp(sX)b)\ge -A_i,\qquad A_i\ge0,$$
uniformly for those choices. Fixed left and right factors and inversions can be absorbed into the increments (for inversions use also $-X$, covered by reversing the parameter). Write $F$ for the density of their product. For any nonnegative $w_i$ summing to one,
$$e^{-C}\le F(h)\le e^C,\qquad C=\tfrac12\sum_i A_iw_i^2.$$
For positive costs use $w_i\propto A_i^{-1}$, giving $2C=(\sum A_i^{-1})^{-1}$. A zero cost permits $C=0$.

If $A_i\le A$ and $\ell=\max(1,\lceil 3A/2\rceil)$, then for $n\ge\ell$,
$$\|F-1\|_\infty\le 2^{-\lfloor n/\ell\rfloor}.$$
In four-dimensional Wilson theory with unitary representation $R$ of dimension $r$, plaquette factor $\exp(\beta\operatorname{ReTr}R(U_p)/r)$, $\beta\ge0$, and no plaquette touching two selected links or traversing one twice, one can take $A=6\beta L_R^2$ where $L_R$ bounds $\|dR(X)\|_{\rm op}$. Such a choice is finite by a bi-invariant metric and minimizing geodesics (CITED). For the defining SU(2) representation $L_R=\pi$ works by the unit quaternion angle. The familiar spin estimates can give better constants in this case.

## Why it works

**CHECKED.** Integrate over partial products $q_i$ with $q_0=1,q_n=h$. The integrand is $\prod_i f_i(q_{i-1}^{-1}q_i)$. To move the endpoint to $\exp(sX)h$ change the internal variables by $q_i\mapsto\exp(s(w_1+\cdots+w_i)X)q_i$. Haar is unchanged, and the new increments are $q_{i-1}^{-1}\exp(sw_iX)q_i$. The log integrand has second derivative at least $-2C$. The same holds after integration for the log density. Indeed its second derivative is the tilted mean of the log second derivative plus the variance of the log first derivative. Compactness justifies differentiation. Independently, multiply the integrand by $e^{Cs^2}$ and use Hölder to preserve log convexity on integrating. Start at a maximum of $F$, with zero first derivative. Integrating to $s=1$ bounds the maximum divided by the minimum by $e^C$. Use mean one.

Split into $\lfloor n/\ell\rfloor$ consecutive blocks of lengths at least $\ell$. Each block has $C\le1/3$ by equal sharing, hence sup deviation at most $e^{1/3}-1<1/2$. The convolution of two probability densities minus one equals the convolution of their centered parts. Sup norms therefore multiply on Haar probability. For Wilson links each of at most six adjacent terms contributes curvature bounded in modulus by $\beta\|dR(X)\|_{\rm op}^2$ by differentiating the unitary matrix twice. Condition on everything except this one private list.

**CHECKED joint version.** For $m$ words suppose each has a list as above with error at most $\delta<1$ uniformly over its exterior. Require that no other word reads that list. Their joint law lies between $(1-\delta)^m$ and $(1+\delta)^m$ times product Haar. Integrate a nonnegative joint test one list at a time, replacing the corresponding word by a Haar argument. The new test depends only on remaining words. The lists may interact with one another through plaquettes. If each word uses a private link just once, changing that link to the word gives a continuous joint density for a continuous positive full law. The comparisons then hold at **every** specified tuple.

**CITED earlier SU(2) options.** For $K=4+6\beta$, independent translated Wilson tilts of length $n\ge4$ also have error at most $(3\pi e/4)^2K^3(1-3/(2K))^{n-4}$. Another bound at all lengths is $(1+x)/(1-x)^3-1$ with $x=e^{-3n/(12\beta+3)}$. These come from the two library entries named above. Their first bound spends four factors on the Fourier tail, their second sums a geometric spin majorant.

**CITED retained signed version.** Let $V_1,U_1,\dots,V_m,U_m$ be independent SU(2) variables with translated densities proportional to $e^{\kappa\operatorname{Re}g}$, $0\le\kappa\le K-4$, possibly different for each link. For $m\ge4$ and complex square-integrable scalar weights $a(U),b(V)$ on the separate lists, the density $G$ of the weighted product $V_1U_1\cdots V_mU_m$ satisfies
$$\|G-\mathbb E a\,\mathbb E b\|_\infty\le B^4 r^{m-4}\|a\|_2\|b\|_2,\quad B=(3\pi e/4)K^{3/2},\quad r=1-1/(75K^2).$$
Here LIBRARY staple-commutator.md, equation (1), gives operator norm at most $r$ for one crossed kernel $\rho_d(vu)$ from the $v$ to the $u$ space for every nontrivial irreducible of dimension $d$. At Haar its norm is $1/d$ by Schur orthogonality applied to the operator times its adjoint. Each density is at most $B$ by integrating the radial normalizer over $1-\operatorname{Re}g\le(1+\kappa)^{-1}$, so changing the two measures gives another bound $B/d$. Integrate pairs backwards, keeping the other variables fixed. Spend four pairs on $B/d$, the rest on $r$. Fourier inversion costs $d^2$ per dimension, leaving $\sum_{d\ge2}d^{-2}\le1$. This is the earlier argument. I did not formalize the crossed operator estimate.

## Limits

The private-list condition is essential for the joint conclusion. Repeating the same word would produce a singular law. The one-block curvature proof also works for a joint density with the same bound along the indicated partial-product changes. Iterating via convolution needs independence again. End insertions depending on a selected list can destroy the curvature hypothesis. This smoothing also works for U(1).

**CHECKED signed obstruction.** At Haar the kernel $\chi_d(V_1U_1\cdots V_mU_m)$ between the two lists has $d^{2m}$ singular values $d^{-m}$. Expand the trace in its cyclic matrix indices. Each list sees each index once, giving two orthogonal systems of products of matrix entries with squared norms $d^{-m}$. Their matching is a permutation. Thus the nuclear norm is $d^m$. Expanding a matching character into separated scalar weights can consume the whole gain.

**CHECKED scope.** The scalar differentiation inequality after clearing the mass and the centered product identity are in work/Frames.lean. Haar substitution, integration and the Lie group steps are by hand.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED on the Wilson action. This permits simultaneous fixed loop values with error $o(1)$ even for polynomially many loops, given sufficiently long private lists. See [frame-pinning](frame-pinning.md) for a selective use. Kill the comparison if a proposed effective measure couples links inside each list with no replacement derivative and factorization bounds.
- Periodic transfer (2026-12-27) — CHECKED recovery of the unweighted line application. For $m$ temporal lines of length $n$ evaluate the joint density at identities. A periodic gauge change by the partial temporal products sets these links to identity and preserves all other Haar integrals, giving $Z^0_n/Z_n$ where $Z^0_n$ fixes all temporal links. This ratio lies between the joint bounds. It is also at least one for a positive transfer since gauge averaging projects out a nonnegative trace. The projected trace still contains the entire invariant spectrum.
