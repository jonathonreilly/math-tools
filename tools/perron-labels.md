---
name: Two-sided bounds from square-root probability tables
does: Bracket the largest squared singular value of a nonnegative amplitude by coarse labels and local product fits.
use_when: A trace bound depends on the largest state and one can control the conditional law on most label pairs.
kind: decay-and-gaps
field: Positive operators and conditional probability
status: conditional
checked: Codex derived the bounds, weighting and limit by hand and kernel-checked the numerical acceptance and rejection criteria.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-projection-counterexamples-for-every-irrational-rotation-September-27-2026/paper.pdf §§4–5, two-endpoint error assignment. The singular-value bounds below are a local derivation.
found: 2026-12-22
---

## Statement

CHECKED · Local extension. The paper supplies the idea of [charging failures at separate endpoints](endpoint-tail.md). It does not state this result.

Let $M\ge0$ be a real kernel on two standard probability spaces with $\iint M^2=1$, acting from the second $L^2$ to the first. Choose finite partitions $A_i,B_j$ of the spaces, omitting null cells, and set
\[
 H_{ij}=\left(\int_{A_i\times B_j} M^2\right)^{1/2},\qquad
 D_{ij}=\langle a_i,M b_j\rangle,
\]
where $a_i,b_j$ are nonnegative unit functions supported in $A_i,B_j$ respectively. They must be chosen once per endpoint. Let $s=\|H\|_{\rm op}$ and take nonnegative unit singular vectors $Hv=su,\ H^\top u=sv$. Put
\[
 \pi_{ij}=u_i H_{ij} v_j/s,\qquad
 e_{ij}=1-D_{ij}/H_{ij}
\]
with zero error for an empty pair. Then $\pi$ is a probability law with marginals $u_i^2,v_j^2$, $0\le e_{ij}\le1$, and
\[
 s^2(1-\mathbb E_\pi e)^2
 \ \le\ \|D\|_{\rm op}^2\ \le\ \|M\|_{\rm op}^2\ \le\ s^2 .
\]
For $e\le\epsilon$ off two sets $U,V$ with $\pi(U\mid i)\le\delta_X$ and $\pi(V\mid j)\le\delta_Y$ on positive marginals, one may replace $\mathbb E_\pi e$ on the left by $\min(1,\epsilon+\delta_X+\delta_Y)$ for nonnegative tolerances. If only the original mass $b=\sum_{U\cup V}H_{ij}^2$ is known, use $\min(1,\epsilon+\sqrt b/s)$.

## Why it works

CHECKED. Apply Cauchy–Schwarz on each rectangle to a pair of unit test functions. Their lists of restricted norms are unit vectors, so the absolute pairing is at most $s$. The compression giving $D$ uses two orthonormal families. Taking absolute values in the finite variational problem permits nonnegative maximizers for $H$. Testing $D$ on these gives $u^\top Dv=s(1-\mathbb E_\pi e)$. The singular equations give the marginals. Charge the two losses before summing, or bound their total by Cauchy–Schwarz against $u_i v_j$. Each $1-e_{ij}$ is the affinity of the conditional density $M^2/H_{ij}^2$ and the product $a_i^2 b_j^2$.

For nested finite partitions generating both sigma fields, choose normalized constant functions on each cell. The upper bound decreases by grouping fine rows and columns in the same block argument. The lower increases by nested compression. The two limits agree. Indeed the step kernels are $\sqrt{\mathbb E[M^2\mid\text{cells}]}$ and $\mathbb E[M\mid\text{cells}]$. They converge to $M$ in $L^2$ by martingale convergence and $(\sqrt a-\sqrt b)^2\le|a-b|$. This implies convergence in operator norm.

CHECKED. If $s^2\ge8/9$ and $\mathbb E_\pi e\le1/8$ then $\|M\|_{\rm op}^2\ge(8/9)(7/8)^2=49/72>2/3$. [Endpoint.certify and Endpoint.reject](../work/openai/b20/endpoints.lean) check the implications for the $2/3$ threshold assuming the scalar bounds on the operator norm.

CHECKED · Robust rejection. For any two binary labels let $p,r$ be the diagonal probabilities of their table and $l,t$ the off-diagonal ones. If the table is within total variation $1/50$ of any balanced binary pair with disagreement probability at most $1/200$, then $\|M\|_{\rm op}^2<2/3$. No balance assumption on the measured labels is needed. Each reference diagonal is at least $199/400$. The sum of the two positive deficits from $199/400$ is at most $1/50$, so $pr\ge199\cdot191/400^2$. Also $l+t\le1/40$. Thus $\det H=\sqrt{pr}-\sqrt{lt}>(194-5)/400$ and its square exceeds $2/9$. Since $\|H\|_F^2=1$, the larger eigenvalue of $HH^\top$ is $(1+\sqrt{1-4(\det H)^2})/2<2/3$. [Veto.robust](../work/openai/b20/veto.lean) checks this scalar implication from the deficit, mismatch and singular-value bounds.

## Limits

CHECKED. For a balanced binary table with correlation $\rho$, $s^2=(1+\sqrt{1-\rho^2})/2$. For a constant label $s^2=1$ even for a perfectly copied uniform index with true squared norm $1/n$. The label table alone can therefore exclude large norm but cannot certify it. Conditional fits chosen separately for every pair can hide that copied index. The averaging law is generally different from $H_{ij}^2$. Refinement gives no rate uniform in another parameter.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, the electrically neutral trace requirement is equivalent to a largest squared singular value of at least $2/3$ under the transfer hypotheses in [coverage](../coverage/openai.md). A balanced sign with $|\rho|>\sqrt{8/9}$ excludes the tested even time. CHECKED for a free Gaussian transverse mode. Open for Wilson SU(2). This test concerns the top state. The library's label-minors test concerns the sum of squared spectral weights.
