---
name: Damping-adjusted Osgood cutoff
does: Rule out finite-time growth of coefficient variation by paying for successive spectral thresholds.
use_when: The growth exponent contains accumulated variation and dissipation controls both halves of the modal energy after a correction.
kind: multiscale
field: Nonlinear wave equations
status: proved
checked: CHECKED by Codex on the modified energy, dyadic comparison and level crossing inequality
source: https://hexagonmath.org/2612.08280v1 §2, global solutions, Steps 1–3
found: 2026-12-26
---

## Statement

PROVED. In a real separable Hilbert space take \(A\ge0\) self-adjoint, \(\lambda=A^{1/2}\) in spectral coordinates, \(m:[0,\infty)\to[\mu_0,\infty)\) locally Lipschitz, \(\mu_0>0\). Consider
\[
 u''+2\gamma(\sqrt A)u'+m(\|\sqrt A u\|^2)Au=0,
\]
with Borel \(0\le\gamma(\lambda)\le G(1+\lambda)\). On \([1,\infty)\) take continuous nonnegative nondecreasing \(\varphi,\gamma_*\) with \(\gamma_*\le\gamma\). Put \(W=\varphi+\gamma_*,\ n(p)=\max_{1\le s\le p}s/(1+\gamma_*(s))\). If \(\int_{(1,\infty)}dW/n=\infty\), data in \(D(A^{3/4})\times D(A^{1/4})\) with
\(\int_{\lambda\ge1}\lambda e^{\varphi(\lambda)}(\lambda^2|\hat u_0|^2+|\hat u_1|^2)d\nu<\infty\)
give a unique global spectral solution (continuous pair in these graph domains, classical modal equations off one null set). Here \(\nu\) is the spectral model measure.

## Why it works

Set \(x=\lambda\hat u,\ v=\hat u',\ S=\int|x|^2,\ c=m(S),\ y=L\int_0^t|S'|\) with \(L\ge1\) a Lipschitz bound on the energy range. The primitive energy dissipates \(4\int\gamma|v|^2\). On \(\lambda\ge1\) correct \(e=|v|^2+c|x|^2\) by \(2\kappa X,\ X=(\gamma/\lambda)\Re(x\bar v)\). Differentiation gives
\(\gamma e\le(3+16G^2/\mu_0)\gamma|v|^2-2X'\).
Thus \(D=\int_{\lambda\ge1}\gamma e\) is time integrable. Taking \(\kappa=\min(1,\sqrt{\mu_0}/(2+4G),4/(3+16G^2/\mu_0))\) gives \(e(t)\le3 e(0)\exp(2y/\mu_0-2\kappa\gamma t/3)\).

For \(t\ge a>0\), while \(y\le z(p)=\frac{\mu_0}2\min(1,2\kappa a/3)(W(p)-W(1))\), the high tail of \(\int\lambda e\) is paid by the initial weight. The low part costs at most \(Cn(p)(1+D)\). Hence \(y'\le Cn(p)(1+D)\). Each crossing of successive \(z\)'s spends the level increment divided by the **upper** \(n\). The required total is infinite.

## Limits

CHECKED. \(2|xv|\le e/\sqrt{\mu_0}\) controls the correction. Since \(n(2p)\le2n(p)\), dyadic right endpoints lose at most two, even with flat levels. The initial unpaid variation costs at most \(y(a)/n(1)\). I did not check the local existence theory or the converse cascade, which uses extra hypotheses and prior orbit enclosures.

## Tried on

- Yang–Mills (2026-12-26) — Untested. For a signed flow in the coupling, look for a positive dissipation integral uniform over both tori before applying a moving threshold. Reject if this is merely extensive, or if the bound only prevents divergence and never forces a drop to \(1/100\).
- Kirchhoff regularity — A slower monotone minorant suffices even for irregular damping.
