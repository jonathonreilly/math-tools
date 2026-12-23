---
name: One-site resampling to remove diagonal current mass
does: Resampling a scalar potential separates advanced and retarded boundary products even when only their difference converges weakly.
use_when: A transport bound may be exhausted by a zero-frequency atom.
kind: decay-and-gaps
field: Random operators
status: proved
checked: Rank-one coefficients, localization of unbounded multipliers and weak-limit step by Codex (hand check)
source: https://hexagonmath.org/2612.05808v2 §12, (12.1), pp. 27–29
found: 2026-12-22
---

## Statement

PROVED, in the paper's iid real Anderson model. Here is the isolated weak-limit test. On a compact energy interval with product energy-sample measure take a real symmetric random Hamiltonian $H$ and bounded purely imaginary Hermitian current $v$ unchanged by resampling a site. Put $G_\pm=(H-E\mp i\eta)^{-1}$ and $A_\pm=\eta G_\pm^*vG_\pm$. Assume a site $x$ can be resampled with unchanged law by adding $h|x\rangle\langle x|$, $h\ne0$ almost surely. Suppose $G_{+,xx},G_{+,xy}$ have finite boundary values with $\Im g_{xx}>0$ almost everywhere. Along any sequence $\eta\downarrow0$ assume the relevant entries of $A_\pm$ are pointwise bounded almost everywhere and uniformly integrable, and $A_+-A_-$ tends weakly to zero in $L^1$ at $xx,xy$. Then $\int E(A_+)_{xy}\,dE\to0$ on the interval.

## Why it works

CHECKED. Put $P=(A_+)_{xy}, Q=(A_-)_{xy}, D=(A_+)_{xx}$. Since $A_-=-\overline{A_+}$, $D$ tends weakly to zero. With $c=(1+hG_{+,xx})^{-1}, b=h|c|^2G_{+,xy}$ the rank-one formula gives $P'=\bar c P-bD,\ Q'=cQ+\bar bD$ after resampling. Subtract $c(P-Q)$ from $P'-Q'$ and add $(b+\bar b)D$ to isolate $(\bar c-c)P$. Replace coefficients by limits using pointwise boundedness. The limiting divisor is nonzero. Restrict to increasing sets bounding the divided coefficients and the pointwise error along the sequence. Dominated convergence and weak testing work there. Uniform integrability removes the restriction.

## Limits

PROVED application. In the paper the weak difference follows after energy integration by cancellation of conjugate spectral kernels. Finite support of $v\delta_0$ allows summation, then Poisson inversion isolates diagonal current mass. Positive boundary density is indispensable to division. I did not check the preceding delocalization proof.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Resampling a group link changes many matrix entries and positivity of a boundary density near zero would conflict with the desired spectral exclusion.
