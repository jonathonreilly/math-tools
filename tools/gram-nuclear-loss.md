---
name: Quadratic nuclear loss for a symmetric synthesis
does: Control cancellation among complex rank-one terms by squared column correlations, uniformly in phase.
use_when: The Gram matrix has a few large off-diagonal entries or more columns than rows.
kind: bound
field: Harmonic analysis and matrix approximation
status: proved
checked: Codex checked the partial-isometry compression with conjugation and the centered phase lower bound.
source: https://arxiv.org/pdf/2612.35941v1 §§3–4 Prop. 3.2, Thm. 4.1 and Lemma 4.2, pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. For a complex matrix $A$ with unit Euclidean columns, any coefficient vector $a$ and $D=\operatorname{diag}(a)$,
$$
0\le\|a\|_1-\|ADA^\top\|_*\le 2\|a\|_\infty\|A^*A-I\|_F^2.
$$
Here $*$ on a norm means nuclear norm, while $\top$ is plain transpose. No rank hypothesis.

For $M=2N-1$, $H(f)_{ij}=f(i+j),\ 0\le i,j<N$, on the cyclic group of order $M$, use the unitary DFT with negative sign. Take nonempty frequency set $S$, $k=|S|$, $A_{ju}=\omega^{ju}/\sqrt N,\ 0\le j<N,\ u\in S,\ \omega=\exp(2\pi\mathrm i/M)$. Put $W=\|A^*A-I\|_F^2/k$. Then
$$
(1-1/\sqrt2)W\le\max_{|\hat f|=1_S}
\left(1-\frac{\|H(f)\|_*}{\sqrt k\|H(f)\|_F}\right)\le 5W/2.
$$

## Why it works

CHECKED. Write $A=UB,\ B=(A^*A)^{1/2}$. Compress by $U^*$ on the left and $\bar U$ on the right, obtaining $BDB^\top$ even for singular $B$. Sum absolute diagonal entries to lower bound its nuclear norm. The triangle inequality in reverse loses twice $\sum_v|a_v|\sum_{u\ne v}|B_{uv}|^2$ at most, since each column of $B$ has squared norm one. Bound by the squared distance of $B$ to identity, then use $|\sqrt x-1|\le |x-1|$.

For Hankel synthesis remove the common scalar $N/\sqrt M$. The squared Frobenius norm differs from $k$ by at most $kW$ by expanding pairwise. This costs at most another $W/2$ in the upper bound. Choosing $a_u=\omega^{-u(N-1)}$ makes column reversal produce $AA^*$, so the loss is $1-(1+W)^{-1/2}$. Row orthogonality of the full Fourier array gives $W\le M/N-1\le1$.

## Limits

The uniform claim assumes equal magnitudes. A small average Gram defect need not bound the worst singular direction. I did not check all separation refinements.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open as a test on a family of compressed loop probes. Compute the squared correlations before invoking a nuclear estimate. A duplicated column pair among arbitrarily many orthogonal columns has vanishing average defect and a null direction. Thus the estimate cannot certify a gap on every vector.
