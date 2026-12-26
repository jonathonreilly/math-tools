---
name: Geometric likelihood weights for centered log moments
does: Cancel a Bayes normalizer and propagate the second and third log moments using only a generating function and its derivative.
use_when: Conditional product structure is exact but normalizing every posterior prevents additive moment estimates.
kind: algebraic
field: Broadcasting on trees
status: proved
checked: CHECKED by Codex by expanding under independent marginal laws and deriving the four-boundary test in coverage.md. The source interval computation was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-exact-reconstruction-threshold-for-the-three-state-symmetric-channel-September-25-2026/paper.pdf §5, weighted fixed-point identities and pointwise inequality, with the positive case in §3
found: 2026-12-22
---

## Statement

PROVED. For a uniform three-valued input let $m_i=3p_i$ with $p$ a positive posterior, and denote coordinate average by brackets. Set $G=(m_1m_2m_3)^{1/3}$, $u_i=\log m_i-\langle\log m\rangle$, $T=1-G$, $W=G\langle u^2\rangle$, $Y=G\langle u^3\rangle$. For the source's negative channel use the edge message $m_e=1-a(m-1)$, $0<a<1/2$. Given an observed independent count $D$ (regular or Poisson of mean $d=a^{-2}$ in §5), combine identically distributed observations conditionally independently given the input. Assume the edge posterior law is permutation symmetric. Let $\Phi(t)=E t^D$, $A=E G_e$. Then
$$E T_{\rm out}=1-\Phi(A),\qquad E W_{\rm out}=\Phi'(A) E W_e,\qquad E Y_{\rm out}=\Phi'(A) E Y_e.$$
At a fixed point replace the outputs by the original statistics. The weighted quantities extend to zero coordinates by $G=W=Y=0$.

## Why it works

CHECKED. Conditional on $D=n$, use the independent edge marginals. The actual density is $Z=\langle\prod_j m_{e,j}\rangle$. As $ZG_{\rm out}=\prod_j G_{e,j}$ and $u_{\rm out}=\sum_j u_{e,j}$, each mixed square or cube contains a singleton factor $E(G_e u_{e,i})=0$ by symmetry. This gives $nA^{n-1}$ for either moment (zero when $n=0$). The same proof works for any fixed number of labels with positive bounded log messages and any independent count with finite third moment.

PROVED use. Put $x=\langle(m-1)^2\rangle/2$, $y=\langle(m-1)^3\rangle/2$. Near uniformity $(T,W,Y)=(x-2y/3,2x-2y,2y)+O(\|m-1\|^4)$. Thus $T+cW+(c+1/3)Y$ kills the cubic. Subtract the exact edge identities before relaxing coefficients. The paper uses a scalar slack parameter $1-\Phi'(A)/d$ and checks a cubic in that parameter by intervals.

CHECKED extension for dependent observations. For a sequential experiment with three equally likely hypotheses, let $G_j$ be the geometric mean of the three likelihoods after step $j$, with $G_0=1$. Given the past, let $r_i$ be the next conditional densities under the hypotheses against a common dominating measure. Bayes' formula gives $E(G_{j-1}-G_j\mid\mathrm{past})=G_{j-1}(1-\int(r_1r_2r_3)^{1/3})$. The mixture density cancels even when the next test depends on the past. This gives an additive nonnegative loss, with no independence hypothesis. For final densities $p_i$ let $B$ be the average of the three pairwise affinities $\int\sqrt{p_i p_j}$. Then $1-B\le 1-EG_{\rm final}\le2(1-B)$ by the [pointwise polynomial certificate](../work/openai/b17/Matchings.lean) on sixth roots. This comparison and the conditional extension are derived here.

## Limits

The fourth power includes two pairs. Symmetry alone does not remove that term. A zero denominator is handled with weighted functions, never by taking a bare log. A shared hidden variable can invalidate branch independence. The global inequality is a separate computer-assisted claim.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worked for an identity only. Give the three matchings of four slab boundaries equal prior. The expected geometric mean is a positive integral over the six pair kernels. Its deficit is within a factor two of the doubled-period deficit, as shown in [the derivation and orientation test](../coverage/openai.md). The sequential loss tolerates dependence. To try the stronger branch moment identities, expose two patches first and test whether the conditional joint density factors for each matching. Conditional independence is unproved and the algebra also holds for U(1). The constructed SU(2) example rules out retaining only individual and pair traces without pricing the missing orientation.
