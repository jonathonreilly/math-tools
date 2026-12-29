---
name: Finite moment deletion at a quadratic channel threshold
does: Exclude infinitely many levels accumulating from below even when the continuum touches the endpoint.
use_when: A smooth interaction gives a negative Sobolev error and free energy vanishes quadratically at one momentum.
kind: decay-and-gaps
field: Spectral theory and scattering
status: proved
checked: CHECKED by Codex by Fourier subtraction, finite codimension and Lean closedThreshold for the final scalar sign.
source: https://doi.org/10.5281/zenodo.25650531 Lemma 2.1, Thm 3.1 and §4, pp. 9–10
found: 2026-12-26
---

## Statement

**PROVED** in a fixed momentum fiber. **CHECKED** sufficient abstract version. Let $D$ be self-adjoint on a Hilbert space, $V_d=\mathbf1_{[-d,0]}(D)\mathcal H$. On a fixed finite-codimension subspace suppose, for all sufficiently small $d>0$ and $v$ there in $V_d$, that $v=Xg+h$ with $X$ linear and $g$ a linear function of $v$ taking values in $L^2$ on a fixed bounded subset of $\mathbb R^2$ inside a fixed flat torus, extended by zero. Let $L(g)=\int M(k)|g(k)|^2dk$ with $M(k)\ge c|k|^2$, $c>0$. Assume constants independent of $d$ with
$$
\|h\|\le K(\|Dv\|+\|g\|_{H^{-4}}),\qquad
\langle v,Dv\rangle\ge L(g)-K(\|Dv\|^2+\|g\|_{H^{-4}}^2).
$$
Then $V_d$ is finite dimensional for some $d>0$, including the kernel.

## Why it works

**PROVED.** In the paper $D=H-\tau$, $\tau=\sqrt{4m^2+|P|^2}$, $g=X^*v$. The one-shell synthesis has smooth intertwining errors. A local coercivity inequality leaves compact error operators on $h$ which are absorbed after killing finite-rank approximants.

**CHECKED.** Impose $\widehat g(j)=0$ for $|j|\le J$. Subtract the zero frequency in each remaining Fourier coefficient. Then $|\widehat g(j)|\le C|j|\int |k||g(k)|\,dk\le C'|j|\sqrt{L(g)}$. The tail of $\sum_j (1+|j|^2)^{-4}|j|^2$ tends to zero, so fix $J$ with $K\|g\|_{H^{-4}}^2\le L(g)/2$. Since $\|Dv\|^2\le-d\langle v,Dv\rangle$, for $Kd<1$ one has
$$
0\ge(1-Kd)\langle v,Dv\rangle\ge L(g)/2.
$$
Thus $g=Dv=h=0$. Only finitely many linear conditions were imposed.

## Limits

If $M$ vanishes on a positive-measure set the conclusion need not follow. A fiber count is not a uniform momentum integral. I did not verify the paper's imported locality, reconstruction and channel-crossing inputs. The argument presupposes a positive lightest mass in that application.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a way to produce the first mass from the Ising hypotheses. Setting $m=0$ loses the isolated shell and, for nonzero total momentum, the quadratic lower bound at a unique minimum. Reconsider only with a separate coercivity mechanism.
