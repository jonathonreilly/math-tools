---
name: Degree needed to see a Wilson vacuum in Haar coordinates
does: Turn a local action estimate into a volume times square-root coupling lower bound on the degree of any successful polynomial observation space.
use_when: A transfer proof seeks low-rank linear measurements by pairing the raw Haar wave function with short loop polynomials.
kind: bound
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex · derived the two partition bounds, conditional polynomial dimension estimate and vacuum projection test by hand
source: https://hexagonmath.org/2612.09611v1 · Motivation only, Worldline Cycles, partial permutation measurements. The SU(2) degree bound is derived here
found: 2026-12-29
---

## Statement

CHECKED here by hand. Consider the pure SU(2) Wilson measure with product Haar probability, action \(\beta\sum_p u(U_p)\), \(u(g)=1-\mathrm{Re\,tr}(g)/2\), \(\beta\ge1\). A periodic spatial box has three integer sides \(L_i\ge3\), \(W=L_1L_2L_3\) sites, and \(3W\) links. Let \(T\) be the symmetric transfer on gauge-invariant spatial Haar \(L^2\), with half the spatial weight on each side. Let \(h\) be its positive unit top eigenfunction. Let \(P_m\) project onto the invariant polynomials of **total** degree at most \(m\ge0\) in the real quaternion link coordinates, \(m\) integer. Put \(K=L_1\lfloor L_2/2\rfloor L_3\ge W/3\). For every \(s>0\),
\[
 \|P_m h\|\le \sqrt{\frac{116}{\beta s}}+
 \left[2 e^4\left(1+\frac{m}{3K}\right)^3s^{3/2}\right]^{K/2}.
\]
In particular \(\|P_m h\|\to0\) for \(m=o(W\sqrt\beta)\) as \(\beta\to\infty\), uniformly in the sides in the sense of arbitrary sequences.

Suppose a linear measurement of the form \(v\mapsto(\langle f_i,v\rangle)_i\) with \(f_i\in\operatorname{ran}P_m\) satisfies, for any integer \(d\ge1\),
\[
 \langle v,(T/\|T\|)^d v\rangle\le\tfrac12\|v\|^2
 \quad\text{on its joint kernel.}
\]
Then \(700(3K+m)>3K\sqrt\beta\), regardless of the number of rows. The constant is conservative.

CHECKED finite-time version. For integer \(N\ge3\) put \(\rho_N=T^N/\operatorname{Tr}T^N\), \(H_N=116+10(\log\beta)/N\). Then
\[
 \sqrt{\frac{\operatorname{Tr}[(P_m T P_m)^N]}{\operatorname{Tr}T^N}}
 \le\sqrt{\operatorname{Tr}(P_m\rho_N)}
 \le\sqrt{\frac{H_N}{\beta s}}+
 \left[2e^4\left(1+\frac{m}{3K}\right)^3 s^{3/2}\right]^{K/2}.
\]
If \(N\ge\log\beta\) and \(700(3K+m)\le3K\sqrt\beta\), the compressed trace retains at most **one quarter** of the true trace. If \(m=o(W\sqrt\beta)\) and \((\log\beta)/N\) stays bounded, the retained fraction tends to zero. This tests the same every-step operation as the [upper estimate](electric-trace-cutoff.md).

## Why it works

**Vacuum action.** Use the [transfer construction](activation-curvature.md). Its continuous kernel before gauge averaging is strictly positive. Taking absolute values improves the top Rayleigh quotient for a sign-changing real function, so the positive top is simple. The kernel preserves the invariant space, and gauge averaging preserves strict positivity. At fixed box and coupling the spatial marginal in periodic time length \(N\) tends in bounded tests to \(h^2\,dU\), since \(T^N/\operatorname{Tr}T^N\) tends in trace norm to the top projection.

Set \(V=WN,\ N\ge3\), \(Z_N(b)=\int e^{-bS}\) on the four-torus with \(S=\sum_p u(U_p)\). For \(b>0\),
\[
 I(b)=\int e^{-bu(g)}\,dg=\frac2\pi\int_0^2 e^{-bu}\sqrt{u(2-u)}\,du\le b^{-3/2}.
\]
Fix a vertex spanning tree to identity by successively absorbing each tree link into a vertex gauge. Haar invariance leaves exactly \(3V+1\) independent links under the reference measure. Requiring each within Euclidean distance \(\beta^{-1/2}\) of identity costs probability at least \((\beta^{-3/2}/8)^{3V+1}\) by integrating the displayed density to \(1/(2\beta)\). Then \(u(U_p)\le8/\beta\) since \(u(g)=|1-g|^2/2\). Hence
\[
 Z_N(\beta)\ge e^{-48V}(\beta^{-3/2}/8)^{3V+1}.
\]
For the upper bound discard all spatial plaquettes and the last temporal layer. Given temporal links, integrate spatial links backwards from the last slice. Each is in exactly one remaining time factor at its elimination, hence
\[
 Z_N(\beta/2)\le I(\beta/2)^{3W(N-1)}\le(\beta/2)^{-9W(N-1)/2}.
\]
The matching volume coefficients of \(\log\beta\) are crucial. Convexity gives
\(\beta E_\beta S\le2(\log Z_N(\beta/2)-\log Z_N(\beta))\).
For a fixed spatial plaquette its mean cost is at most \(E_\beta S/V\) by translations. Divide by \(V\). The coefficient of \(\log\beta\) is \(3/V+9/N\le10/N\) and the constant is \(96+(27+6/V-9/N)\log 2<116\). This gives a finite-time bound \(H_N/\beta\) for each spatial plaquette. For the vacuum send \(N\to\infty\) **first**, with \(\beta,W\) fixed. Thus \(\int u(U_p)|h|^2\,dU\le116/\beta\).

**Conditional dimension.** Choose \(K\) plaquettes in directions 1 and 2 at all first and third coordinates, with second coordinate \(0,2,\ldots,2\lfloor L_2/2\rfloor-2\). Keep only each lower direction-1 link free and condition on all others under Haar. No chosen link belongs to another selected face. Each selected holonomy is thus an independent Haar variable. If \(E_s\) denotes total selected cost at most \(Ks\), conditional Haar probability is at most \([e I(1/s)]^K\le(e s^{3/2})^K\).

For each conditioning, a polynomial \(f\) restricts to the degree-\(m\)-or-less space on \((S^3)^K\). Its dimension is at most \(2^K\binom{3K+m}{3K}\), by reducing the fourth coordinate in each quaternion to exponent zero or one. This full space is translation invariant, hence the sum of squares of an orthonormal basis is constant and equals its dimension. Point evaluation squared is bounded by this dimension times the conditional squared norm. Integrate over \(E_s\) and then the conditioning, using \(\binom{n}{k}\le(en/k)^k\), to get
\[
 \|1_{E_s}f\|^2\le
 [2 e^4 (1+m/(3K))^3 s^{3/2}]^K\|f\|^2.
\]
On the complement, Markov gives \(\|1_{E_s^c}h\|^2\le116/(\beta s)\). Split \(\langle f,h\rangle\) and take the supremum over unit \(f\). Taking \(s=A/\beta\) for arbitrary fixed \(A\) and then \(A\to\infty\) proves the limit.

**Keep the finite time.** For \(Q=1_{E_s}\) the polynomial bound controls \(\|QP_m\|=\|P_mQ\|\). Split
\[
 \sqrt{\operatorname{Tr}(P_m\rho_N)}=\|P_m\rho_N^{1/2}\|_{\rm HS}
 \le\|P_m Q\|+\|(I-Q)\rho_N^{1/2}\|_{\rm HS}.
\]
The last square is the spatial probability of \(E_s^c\), at most \(H_N/(\beta s)\) by the same Markov argument. Jensen on each eigenvector of the compression within the range of \(P_m\) gives \(\operatorname{Tr}[(P_m T P_m)^N]\le\operatorname{Tr}(P_m T^N)\). The same choice \(s=A/\beta\) proves the limit. At \(N\ge\log\beta\) the choice below works with \(H_N\le126\), as \(16\cdot126<2500\). Squaring gives the retained fraction at most \(1/4\).

**Test the kernel.** If \(700(3K+m)\le3K\sqrt\beta\), take \(s=2500/\beta\). The first term is below \(1/4\) and the bracket is at most \(2\cdot3^4/14^3<1/16\). Thus \(\|P_mh\|\le1/2\). For \(v=(I-P_m)h\) the Rayleigh quotient is at least \(|\langle h,v\rangle|^2/\|v\|^2=\|v\|^2\ge3/4\), since the normalized power dominates the top projection.

## Limits

This concerns unweighted Haar coordinates on the full space, including the vacuum. It gives no lower bound on a gap or the degree needed for the centered space alone. It leaves open an exact vacuum functional, a transfer step applied to the rows, a ground-state transform, or high-degree features with few coordinates. The [simultaneous rotation bound](electric-trace-cutoff.md) gives an upper bound of the same order for approximating the vacuum. It does not supply the desired bound on excited states. The analytic proof here is by hand. [Lean](../work/2026-12-27/b04/Cutoff.lean) checks the cleared numerical comparisons.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED · The first cutoff of the [permutation argument](permutation-shells.md) fails for raw polynomial rows of degree \(o(W\sqrt\beta)\), including products of fundamental loops of smaller total length. It fails even with every center sector represented. ARGUED · Start with a weighted row and test its normalized overlap with \(h\) before trying to count excited modes. This obstruction comes from localization of the vacuum, a phenomenon also present for Abelian models.
