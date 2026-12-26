---
name: Swap posterior as an odd projection
does: Bound a doubled-period trace defect by a capped sum of conditional exchange errors with no factor for the number of scales.
use_when: A real nonnegative half-period kernel gives the two possible pairings of two independent periodic histories.
kind: decay-and-gaps
field: Transfer operators and probability
status: proved
checked: Codex derived the projection, conditional Gram test and tail bounds by hand. Lean checked the integer budget.
source: https://hexagonmath.org/2612.08382v1 Part I.1–I.4, pp. 4–6 for the tail argument. Prior projection at https://github.com/nihilist-narwhal/yang-mills/blob/aef39e55a4d6a725d340946a6ff68cab27ba8a7d/E21-pairing.md#L10-L55 via the existing pairing-projection entry
found: 2026-12-26
---

## Statement

CHECKED. Let \(D\) be even, \(T\) a symmetric nonnegative real transfer kernel on a probability space with periodic path laws, and \(K=T^{D/2}\) a nonzero Hilbert–Schmidt kernel. Use operator powers. Let \(p_j\) be the density of two independent length-\(D\) cycles observed in both windows of integer radius \(0\le j<D/4\) at \(0,D/2\). Let \(q_j\) exchange the two copies in the second window. Set
\[
 m_j=(p_j+q_j)/2,\qquad b_j=(p_j-q_j)/(p_j+q_j)
\]
with zero at null denominators. The \(L^2(p_j)\) projection of one onto tests odd under each single-window exchange is \(b_j\). The values \(V_j=E_{p_j} b_j=E_{p_j} b_j^2\) increase weakly with \(j\). For \(B=\operatorname{Tr}T^{2D}/(\operatorname{Tr}T^D)^2\),
\[
 1-B\le V_0\le1-B^2 .
\]

CHECKED extension. Take any sigma-field \(\mathcal F\) of swap-invariant information at radius zero. Under \(m_0\), suppose outside probability \(\delta\)
\[
 W=E_{m_0}(b_0^2\mid\mathcal F)
 \le a+\eta\sum_{i=0}^J F_i(H_i-H_{i+1}).
\]
Here \(a,\eta,F_i\ge0\) are deterministic, \(1=H_0\ge\cdots\ge H_{J+1}\ge0\) are random and \(F_i E_{m_0}\sqrt{H_i}\le C\). For \(t=\eta C\le1\),
\[
 1-B\le\delta+a+t(2+\log(1/t)),
\]
with the continuous value at zero. This is the new application of the method from the photon paper. That paper makes no transfer claim.

**CHECKED concrete version.** Write \(X=(x,x')\) for both first ends and \(Y=(y,y')\) for the two partners. Use standard Borel spaces. Condition on \(X\) under \(m_0\), writing \(m_X\) for the conditional law on \(Y\). Its swap is itself. Choose increasing finite-dimensional spaces of partner-swap-odd tests, dense in the odd part of \(L^2(m_X)\) in the limit. Use measurable spanning lists. Let \(R_i(X)\) be the squared norm of the projection of \(b_0(X,\cdot)\) on space \(i\ge0\), \(R_{-1}=0\), \(d_i=\sqrt{R_i-R_{i-1}}\). Use the marginal of \(X\) for the following probabilities and means. For an integer \(L\ge0\) suppose
\[
 \Pr\left\{\sum_{i\ge0}2^{-i}d_i^2>2^{-2L}\right\}\le\delta,
 \qquad M=\sup_{i\ge0}2^{i/2}E d_i < \infty .
\]
Then
\[
 1-B\le\delta+(2L+2+\sqrt2)\,2^{-L}M,
 \qquad -\log B\ge \tfrac12 E R_i\quad\text{for each }i.
\]
Both tests use quantities from the original unswapped histories. Neither requires evaluating the likelihood ratio pointwise.

## Why it works

CHECKED. Both single swaps interchange \(p_j,q_j\). Thus for any odd test \(f\), \(E_{p_j}f=E_{m_j}b_j f=E_{p_j}b_j f\), since \(b_j f\) is even. Equivalently take the closed odd subspace in \(L^2(m_j)\), whose norm agrees with \(L^2(p_j)\) on odd functions. Window enlargement retains all earlier tests. At radius zero the single-cycle density is \(K(x,y)^2/\operatorname{Tr}K^2\). Integrating \(\sqrt{p_0 q_0}\) gives the four-kernel cycle \(B=E_{m_0}\sqrt{1-b_0^2}\). Use \(u\le\sqrt u\) on the unit interval and Jensen. This also verifies the earlier library identity without relying on a reported computation.

The densities relative to \(m_0\) are \(1\pm b_0\). They have conditional mean one on \(\mathcal F\), even if the two windows are highly dependent. The bounded variable \(W\) has mean \(V_0\). Apply the capped inequality in [tilted-tails](tilted-tails.md) with this mixture as reference and unit tilt.

CHECKED. The \(X\) marginals of the two pairings agree. For each finite list of odd tests \(f_a\) spanning space \(i\), take \(G_{ab}=E_{p_0}[\bar f_a f_b\mid X]\), \(v_a=E_{p_0}[\bar f_a\mid X]\). Then \(R_i=v^*G^\dagger v\) with the Moore–Penrose inverse. Indeed the Gram entries are even and \(E_{m_X}[\bar f_a b_0]=v_a\). Thus singularities of a redundant list are harmless. With \(\mathcal F=\sigma(X)\), density and orthogonal differences give \(\sum_i d_i^2=W(X)\le1\). Jensen gives \(B^2\le1-E W\), proving the lower test.

On the good set, \(d_i\le\min(1,2^{i/2-L})\). For \(i\le2L\) charge \(E[d_i^2\,\mathbf1_{\rm good}]\le 2^{-L}M\) per level. The remaining levels cost at most \(M\sum_{i>2L}2^{-i/2}=(1+\sqrt2)2^{-L}M\). Charge the bad set just once.

The general tail criterion also applies. On the good set put \(H_{i+1}=2^{2L}\sum_{k\ge i}2^{-k}d_k^2\), taking zero off it. Use \(H_0=1,F_0=0,F_{i+1}=2^i,\eta=2^{-2L}\). Then \(F_{i+1}E\sqrt{H_{i+1}}\le 2^{L+1}M\) by summing the individual square roots. Apply the finite bound to truncated sums and pass by monotone convergence. This sometimes improves the direct level count.

## Limits

An odd summary supplies a lower test. An upper estimate must price all remaining odd information. Entrywise signs in \(K\) invalidate the affinity identity. A single undamped level with \(H_i=1\) forces \(C\ge F_i\). Orthogonal differences always give nonnegative terms. The weighted probability and first-moment bounds are extra hypotheses. Very small Gram eigenvalues can make the finite measurements unstable.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing for opposite slices of the four successive rectangular doublings. CHECKED. In each, \(\delta+a\le1/16000\) and \(t\le1/20000\) give \(1-B\le1/1501\), since \(t(2+\log(1/t))\) increases and \(\log 20000<10\) by \(e>2.7\). Thus \(-\log B\le1/1500\). The weights \(8,4,2,1\) cost \(1/100\) in total. [Lean](../work/Abel.lean) checks the cleared rational thresholds. First test the conditional variance in the lowest nontrivial representation after multiplying two high ones. A large residual there invalidates any tail estimate based only on increasing representation degree. No estimate on the Wilson weight has been established.
- SU(2) Wilson test (2026-12-26) — CHECKED reduction. At a fixed finite lattice take the odd parts of products of matrix coefficients on the partner links with total spin Casimir \(\sum_e s_e(s_e+1)\le2^i\). These lists are finite. Their union is dense by the CITED Peter–Weyl theorem and density of continuous functions for each finite Borel measure, followed by antisymmetrization. The conditional Gram matrices use the interacting law. Taking \(L=8\), \(\delta\le1/16000\), \(M\le1/160\) suffices by the preceding bounds. Test a few odd differences of gauge-invariant loop observables before attempting uniform estimates. A single level with \(\Pr(R_i>2^{i-16})>1/16000\) kills this choice of constants, since the weighted sum dominates \(2^{-i}R_i\).
