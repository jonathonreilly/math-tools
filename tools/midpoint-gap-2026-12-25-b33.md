---
name: Midpoint decay from a dense family or random signed mixtures
does: Converts long-separation tests in finite volumes into a common spectral gap on the vacuum complement of one specified limit.
use_when: Physical-time correlations are log-convex and one can control mixtures of field insertions more readily than a full thermal trace.
kind: decay-and-gaps
field: Euclidean field theory and probability
status: conditional
checked: Codex rederived the interpolation and spectral projection arguments and checked the finite sign inequalities and threshold examples in Lean. No Wilson estimate.
source: https://github.com/zainkhan20078-spec/yang-mills-mass-gap-attempt/blob/1d284b2a4f3fb6a4ffd0407a2b10fc3101ee3d98/Zain-Khan-Yang-Mills-paper.pdf §5 Theorem 5.3 p. 6 and https://hexagonmath.org/pdf/2612.07558v1 §§6.3–7 pp. 16–18 for motivation only
found: 2026-12-28
---

## Statement

**PROVED as an implication in Theorem 5.3.** In one limiting theory let \(H\ge0\) be self-adjoint, \(H\Omega=0\), \(\|\Omega\|=1\). The centered vectors \(v_i\) of a family of fields have closed linear span \(\Omega^\perp\). For fixed slab widths \(s_i\) let \(h_{i,L}=L/2-s_i\). Assume nonnegative log-convex connected reflected torus correlations \(G_{i,L}\) on \([0,h_{i,L}]\) converge at each fixed \(t\ge0\) to \(\langle v_i,e^{-tH}v_i\rangle\) as \(L\to\infty\). The paper takes the continuum limit at fixed period first. If one \(M>0\) satisfies
\[
 \limsup_{L\to\infty}(2/L)\log G_{i,L}(h_{i,L})\le -M
\]
for every \(i\), then \(H|_{\Omega^\perp}\ge M\). Use \(\log0=-\infty\) and the multiplicative form of log-convexity.

**CHECKED extension of the library entry of 2026-12-26.** It suffices to have for each \(i\) a fixed anchor \(t_i\ge0\), an eventual bound \(G_{i,L}(t_i)\le B_i<\infty\), log-convexity from there to the tested endpoint, and convergence on an unbounded set of fixed times \(t>t_i\). An arbitrary sequence of endpoints tending to infinity in physical units works with the rate normalized by the endpoint itself. The common theory and common rate are essential.

**CHECKED new sufficient tests.** These are my deductions. The paper on quadratic twists prompted the question about testing many directions together. It makes no spectral claim. Take a countable total family as above, increasing finite lists \(I_n\) exhausting it, and a common admissible endpoint \(h_n\to\infty\) for each list. Assume the anchor, log-convexity and fixed-time hypotheses along this sequence. For a real matrix \(C_n\) indexed by \(I_n\) require \((C_n)_{ii}=G_{i,n}(h_n)\). One can use the real part of a complex correlation matrix. Take fixed positive weights for each test, \(w_{i,n},z_{i,n}\), with \(\log^+(1/(w_{i,n}z_{i,n}))=o(h_n)\) for each fixed \(i\). Write
\[
 Q_n=\sum_{i,j\in I_n}\xi_i w_{i,n}(C_n)_{ij}z_{j,n}\eta_j,\qquad
 \epsilon_n>0,\qquad \limsup_n h_n^{-1}\log\epsilon_n\le -M<0 .
\]
The probabilities below concern **only the probes**, with the correlations and weights held fixed. Each condition is sufficient on its own, eventually in \(n\).

1. All signs in \(\xi,\eta\) are independent and fair. If \(\Pr(|Q_n|\le\epsilon_n)>3/4\), the gap is at least \(M\). No matrix positivity is needed for this extraction.
2. For real symmetric positive semidefinite \(C_n\), set \(\eta=\xi,\ z=w\) with independent fair coordinates of \(\xi\). Now \(\Pr(Q_n\le\epsilon_n)>1/2\) suffices for the same rate.
3. All coordinates of the two probes are independent uniform on \([-1,1]\). If \(\liminf_n h_n^{-1}\log\Pr(|Q_n|\le\epsilon_n)\ge-\gamma\) with \(0\le\gamma<M\), the gap is at least \(M-\gamma\).

## Why it works

**CHECKED finite extraction.** For any entry \(i,j\) freeze all signs except \(\xi_i=\sigma,\eta_j=\tau\). Then \(Q=a+b\sigma+c\tau+d\sigma\tau\) with \(d=w_i C_{ij}z_j\) independent of the frozen signs. More than three quarters success forces at least one group of four successes for this entry. The alternating average of that group is \(d\), hence \(|d|\le\epsilon\). For the positive semidefinite case freeze all except \(\xi_i\). A pair of successes exists. Its average is \(w_i^2 C_{ii}\) plus a nonnegative quadratic form on the other coordinates.

Both thresholds are sharp. Two copies of one vector of energy \(m\in(0,M)\) give \(C=e^{-mh}\mathbf1\mathbf1^\top\) in dimension two. At unit weights \((\xi_1+\xi_2)(\eta_1+\eta_2)\) vanishes with probability \(3/4\), its same-sign square with probability \(1/2\). The rate \(M\) is false. Lean checked the grouped four-value inequality, the two-value inequality and the finite threshold examples in [Probe.lean](../work/Probe.lean). The identification of groups with probe outcomes is by hand.

**CHECKED continuous extraction by hand.** After freezing the other coordinates, slice at \(\eta_j=y\). The success probability in \(\xi_i\) is at most \(\min(1,\epsilon/|b+dy|)\), taking the value 1 at a zero denominator. If \(|d|>\epsilon\), put \(u=\epsilon/|d|\). Each superlevel interval for \(\min(1,u/|y|)\) has greatest overlap with \([-1,1]\) when centered. Integration gives the upper bound \(u(1+\log(1/u))\), uniformly in the shift \(b/d\). If along a subsequence \(|d|\ge e^{-(M-\gamma-\delta)h_n}\) for any \(\delta>0\), then \(u\le e^{-(\gamma+\delta/2)h_n}\) eventually there. The upper bound is increasing in \(u\) and contradicts the probability hypothesis. Dividing out the diagonal weights loses no exponential rate in any of the three tests.

**CHECKED spectral step by hand.** In a positive transfer representation, centering an insertion by its mean times the empty slab preserves the squared amplitudes. In an eigenbasis the reflected trace has summands \(|A_{jk}|^2\lambda_j^{a-t}\lambda_k^{b+t}/Z\), with \(a,b\) fixed within that volume. Hölder gives log-convexity where these powers are defined. It passes to finite pointwise limits. For a fixed allowed time put \(\alpha=(t-t_i)/(h_n-t_i)\). Then
\[
 G_{i,n}(t)\le B_i^{1-\alpha}G_{i,n}(h_n)^\alpha
 \quad\Longrightarrow\quad
 \langle v_i,e^{-tH}v_i\rangle\le B_i e^{-m_*(t-t_i)}
\]
where \(m_*=M\) or \(M-\gamma\) as applicable, taking \(B_i>0\). Positive spectral mass on \([0,m_*-\delta]\), \(0<\delta\le m_*\), contradicts this along the unbounded times. The associated projections thus annihilate the entire closed span.

## Limits

The signed tests need a simultaneous endpoint. For unequal widths choose it at or below the shortest available interval and verify decay there. Individual midpoint estimates do not automatically give the mixture hypotheses. No sampling experiment proves any of the probability bounds. Testing a finite list can miss a sector, and a direct sum of energies \(1/i\) passes separate positive rates without a gap. Nonzero excitations, totality, continuum convergence and identification of the physical fields require their own proofs. Only the finite sign checks above were kernel-checked.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · open.** Use successively more centered positive-time gauge-invariant words in one reconstructed phase. Start with the positive semidefinite reflected form, including a probe outside the scalar sector. Test a two-word block for a between-phase variance floor or a nonvanishing low-energy projection. Either kills a common positive rate. Exponential downweighting of a fixed bad word is forbidden. A scalar-only family gives at most a scalar-space conclusion. The extraction also works for U(1). Distinguishing the theories must enter in proving a probability bound.
- **Infinite-volume quantum spin systems. ARGUED · untested.** The same test applies to local words dense in a specified ground-state representation. Degenerate phases mixed in the limit can fail the anchor-to-endpoint decay test. No general decision procedure for the spectral gap follows.
