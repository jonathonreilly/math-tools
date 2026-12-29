---
name: Two matrix moments for a chosen spectral subspace
does: Gives the sharp closed-interval feasibility test for an energy threshold on selected combinations of measured columns.
use_when: Mixed correlations have arbitrary signs and the two matching autocorrelation matrices are available.
kind: comparison
field: Spectral theory
status: proved
checked: Hand derivation of the multi-column extension, including singular data and the converse realization.
source: https://github.com/arivero/ym-gap/blob/8d7b39b38c9d981b76285a374a518e44193fc438/notes/wilson-profile.md, §2 for one column
found: 2026-12-27
---

## Statement

CHECKED extension of a PROVED one-probe test. Fix finite Hermitian matrices $A,B$, a column selector $C$ and $0<q\le1$. There are a Hilbert space, a positive contraction $X$ and columns $V$ with $V^*V=B$, $V^*XV=A$ and $\mathbf1_{(q,1]}(X)VC=0$ if and only if
$$
 0\preceq A\preceq B,\qquad B-A\succeq(q^{-1}-1)P,\qquad P=AC(C^*AC)^+C^*A,
$$
where $+$ is the Moore–Penrose inverse. In a transfer model $X=e^{-sH}$, the edge tested is $M=-\log(q)/s$, $s>0$. The converse permits endpoints of the closed interval.

## Why it works

$P$ is the compression by $A^{1/2}$ of the projection onto $\operatorname{ran}(A^{1/2}C)$. For $Y=V^*X\mathbf1_{[0,q]}(X)V$, $YC=AC$ implies $Y\succeq P$ by the same projection identity. On $[0,q]$, $1-x\ge(q^{-1}-1)x$. Conversely put matrix weights $B-A-(q^{-1}-1)P,P/q,A-P$ at $0,q,1$. They have the two moments, $(A-P)C=0$, and stacking their square roots gives $V$.

## Limits

Requires common source columns for both readings. The compactification includes arbitrarily high and arbitrarily low energies in the closure. Finite data can miss whole sectors.

## Tried on

- Yang–Mills (2026-12-27), ARGUED. Apply to reflected Wilson words with both autocorrelations retained. A negative quadratic form kills the proposed probe edge. CHECKED on $B=I_2$, $A_{ii}=1/2$, $A_{12}=A_{21}=-1/4$, $C=e_1$. The upper limit on $sM$ drops from $\log2$ for a scalar reading to $\log(10/7)$. Open on Wilson data.

