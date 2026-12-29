---
name: Removing a conjugation average from a rank-one tangent bound
does: Converts a spectral tangent bound into a sharp directional lower bound even for an indefinite perturbation.
use_when: A positive rank-one matrix is defined by a symmetrically integrated quadratic pencil.
kind: comparison
field: Spectral inequalities
status: proved
checked: CHECKED by Codex by expanding the trace in two bases and integrating the tangent kernel. No general sharpness audit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-One-Dimensional-Lieb-Thirring-Constants-September-23-2026/paper.pdf §§3–4, rank-one comparison
found: 2026-12-28
---

## Statement

PROVED. Fix \(0<\sigma<1,\ \delta>0,\ \beta=\sigma-1/2\), a positive diagonal \(K\) and a real symmetric \(B\) of the same finite size. Write
\[
 f(0)=0,\quad f'(u)=(\max(u,0)+\delta)^{\beta-1},\quad
 c=\sigma/\int_{\mathbb R}(1+s^2)^{\beta-1}ds,
 \quad D=K^2-B^2.
\]
Set \(X_s=(sI-B)^2+D\) and \(M=c\lim_{R\to\infty}\int_{-R}^R(f(X_s)-f(s^2)I)ds\). If \(M=aa^T\), then, for \(m=|a|^2\),
\[
 a^TDa\ \ge m\big((m+\delta^\sigma)^{1/\sigma}-\delta\big)
 \ \ge m^{1+1/\sigma}.
\]

## Why it works

Concavity on vectors and a shift of the scalar integral give \(e^TMe\le\mu(e^TK^2e-(e^TBe)^2)\) for unit \(e\), with \(\mu(z)=c\int(f(s^2+z)-f(s^2))ds\) increasing through zero. Hence every \(X_s\ge0\). For \(m>0\) choose \(d=\mu^{-1}(m)\). On the positive axis \(\mu(z)=(z+\delta)^\sigma-\delta^\sigma\). Take the operator tangent to \(f\) at \((sI-B)^2+dI\) using its positive mixture of negative resolvents with weight \(v^\beta\). Integration gives
\[
 M\le mI+\mu'(d)\mathcal P(D-dI).
\]
CHECKED. Integrating the divided difference by completing the square in \(s\) gives multiplier
\(\int_0^1(1+u(1-u)(b_i-b_j)^2/(d+\delta))^{\sigma-1}du\)
in the \(B\) basis. The gamma integral with shape \(1-\sigma\) makes this an even Gaussian mixture. Thus \(\mathcal P\) averages conjugations by \(U=e^{itB}\). Pair with \(M\) and use \(M^2=mM\) to get \(\operatorname{tr}M\mathcal P(D)\ge md\).

The useful removal step is more general. For increasing \(f\), the eigenbasis expansion of \(\operatorname{tr}(f(X)-f(UXU^*))(X-UXU^*)\) is a sum of nonnegative scalar differences times squared overlaps. At \(X=X_s\) this trace equals \(\operatorname{tr}f(X_s)(2D-UDU^*-U^*DU)\). Subtract the scalar counterterm, integrate and average to get \(\operatorname{tr}MD\ge\operatorname{tr}M\mathcal P(D)\). Subadditivity gives the last power bound.

## Limits

Rank one makes a single tangent level exact. The same trick works for a scalar multiple of a projection. A general positive matrix has several levels. Use the integrated resolvent deficit there. Symmetric cutoffs cancel the odd leading term. The argument gives no order comparison between \(D\) and \(\mathcal P(D)\).

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Test a single transfer eigenvector against a time generator with a removable conjugation average. Reject the rank-one reduction for the pressure if the remaining multiplicities are unbounded. A diagonal matrix with many equal small excitations already defeats a dimension-free trace inference from one direction. Failed as a standalone route.
