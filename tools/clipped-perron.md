---
name: Strict spectral decisions from a clipped logarithmic residual
does: Classify reachable integer matrix radii using one approximate fixed point even at equality.
use_when: A homogeneous min–max map gives a different comparison matrix at every positive vector.
kind: computation-to-proof
field: Nonnegative matrices and games
status: proved
checked: CHECKED by Codex (checking determinant separation, the inverse bound and removal of the clip).
source: https://hexagonmath.org/2612.07469v1 §§2–4, separation lemma and threshold test
found: 2026-12-27
---

## Statement

PROVED. Take integers $n,s\ge1,U\ge0$, nonempty $S\subseteq[n]$, and a monotone degree-one homogeneous $F:\mathbb R_{>0}^n\to\mathbb R_{\ge0}^n$. In the yes case at each $x>0$ some integer $M\in[0,U]^{n\times n}$ has $F(x)\le Mx$ and $\rho(M_{RR})<s$. In the no case some such $M$ at each $x$ has $Mx\le F(x)$ and $\rho(M_{RR})\ge s$. Here $R$ is reachable from $S$ along positive row-to-column edges, including $S$. Assume one of these promises.

Choose integer $b$ with $2^b\ge s+U+1$. Set $L=n!(s+U+1)^n$, $K=8L$, $\lambda=s-2/K$, $\delta=1/(4K(s+1))$, $a=3+n^2+bn$, $H=1+a(n+1)$, $C=H+n(b+1)+2$. Define $G(y)=\min(C,\log\max(1,F(e^y)/\lambda))$ coordinatewise. Every $y\in[0,C]^n$ with $\|G(y)-y\|_\infty\le\delta$ gives yes iff $\max_{i\in S}y_i<H$. In the no case the maximum exceeds $H$.

## Why it works

CHECKED. Strip all zero roots from $\det((s+t)I-M_{RR})$. The remaining constant has modulus at least one and the coefficient sum is at most $L$, so nonzero displacements have modulus at least $1/L$. In the yes case $N=M_{RR}$ has radius below $\beta=s-3/K$. With $x=e^y$ the residual implies $x_R\le2\mathbf1+Nx_R/\beta$. Invert $(Ks-3)I-KN$ positively. Cramer's rule bounds each coordinate by $2LK^n<e^H$ since the denominator is an integer. In the no case each edge gives $y_j\le y_i+\log s+\delta$. Low starts leave two units of room along simple paths, deactivating the upper clip on $R$. Then $Nx_R\le\lambda e^\delta x_R<s x_R$, impossible by diagonal scaling.

## Limits

A unit edge floor after scaling and a spectral separation bound matter. Dividing by $s$ would leave every scalar equality point fixed. CITED fixed-point oracle in the source. Its complexity and the author's formal development were not replayed.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, open only for a finite branching certificate. Require a fixed-size rational comparison with cutoff-independent separation. If the states enumerate all boundary links, even $1/K$ collapses. A small residual cannot repair that.
