---
name: Truncating cancellation in two-dimensional matrix products
does: Turn long excess cancellation into a near-total cancellation on an inner interval with a fixed logarithmic loss.
use_when: One can exclude catastrophic losses probabilistically but needs a bound on average losses at doubling.
kind: multiscale
field: Dynamical systems and matrix cocycles
status: proved
checked: Author of this entry rederived the norm comparison, truncation constants and summation by hand.
source: §6 four-point comparison through doubling https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/scales.tex#L28-L169 | §3 probabilistic input https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/cancellation.tex#L10-L25
found: 2026-12-22
---

## Statement

**PROVED.** Let \(T_{i,j}\in SL_2(\mathbb R)\) be transfers on integer times with \(T_{i,k}=T_{j,k}T_{i,j}\), Euclidean one-step norms at most \(M\ge2\). Put \(g(i,j)=\log_M\|T_{i,j}\|\), \(L=i-n,\ R=i+n,\ L'=i-s,\ R'=i+s\), integers \(1\le s\le n\). Write \(D=n-\min(g(i,L),g(i,R))\), \(\ell_n=g(i,L)+g(i,R)-g(L,R)\). Then
\[
 \min(g(i,L'),g(i,R'))\ge s-D,\qquad
 \ell_s\ge\min(\ell_n,2s-2D)-2\log_M6.
\]
If the law of \(g\) is stationary and, for some \(0<\delta<1\), the event of both wings at least \((1-\delta)s\) and total at most \(\delta s\) has probability at most \(C e^{-\gamma s}\) for every \(s\), \(\gamma>0\), then \(e_n=1-\mathbb E g(0,n)/n\) obeys \(e_n\le e_{2n}\le C'(e_n+1/n)\) with \(C'\) depending only on \(\delta,C,\gamma\).

## Why it works

**CHECKED.** At base \(i\) write \(D_j=\|T_{i,j}\|\), \(a_j\) a top right singular unit vector. The normalized ratio \(R_{jp}=\|T_{p,j}\|/(D_jD_p)\) lies between \(Q_{jp}\) and \(3Q_{jp}\) for
\[
 Q_{jp}=\max(|a_j\wedge a_p|,D_j^{-2},D_p^{-2}).
\]
Test on the image of \(a_p^\perp\), and use both norm ratios for the lower bounds. Pull a unit vector at \(p\) back to components at most \(D_p^{-1},D_p\) in this basis to obtain the sum of the three terms as upper bound. The sine triangle inequality gives \(R_{jp}\le6\max(R_{jl},R_{lp})\). Apply twice along \(L',L,R,R'\). Each outer link has ratio at most \(M^{-2s+2D}\) by the triangle inequality. Take negative logarithms.

For \(\ell_n>H(1+D)\), choose \(s=\lfloor\ell_n/2\rfloor\le n\). With \(H\) large enough \(2D+2\log_2 6\le\delta s\), so this is the rare event. Its contribution to \(\mathbb E\ell_n\) is at most \(\sum_{s\ge1}(2s+2)Ce^{-\gamma s}\). Else pay \(H(1+2ne_n)\) in expectation. Use \(e_{2n}-e_n=\mathbb E\ell_n/(2n)\).

## Limits

**ARGUED.** The determinant-one two-dimensional geometry is essential. The paper proves the probability input for large sine-map parameters using matched outward paths, a cubic approximation and a pole test. It is an additional hypothesis for other cocycles. The doubling estimate alone gives no positive Lyapunov exponent.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. Wilson transfers act on a space of growing dimension. A two-dimensional projection must compose exactly and control the discarded multiplicities. A direct sum of identical projected blocks already defeats the latter inference.
