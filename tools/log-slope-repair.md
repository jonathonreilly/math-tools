---
name: Estimating a smoother difference of log slopes
does: Recover a second derivative of a difference before individual third-derivative noise enters.
use_when: Two monotone profiles have a common rough factor in their slopes and only noisy function values are observed.
kind: comparison
field: Statistical inverse problems for diffusions
status: proved
checked: Codex checked the Wronskian cancellation, pilot correction and bandwidth powers by hand.
source: https://arxiv.org/pdf/2612.37289 §§2 and 3.2, (2.1)–(2.4), (3.2)–(3.3), printed pp. 2–5
found: 2026-12-29
---

## Statement

PROVED. On $[0,1]$ take $Lu=Du''+bu'$, $D\ge d_*>0$, $\|D\|_{C^s}+\|b\|_{C^s}\le M$, integer $s\ge2$, with absorption at both ends. Let $q_i(x)$ be eventual left-exit probability when independent Poisson resets to the original start $x$ have fixed rates $0<\lambda_1<\lambda_2$. Write $h_i=q_i''/q_i'$, $z=\log(-q_1')-\log(-q_2')$. Then $z$ is uniformly $C^{s+2}$ and
\[
 2(\lambda_2-\lambda_1)/D=z''-(h_1^2-h_2^2)/2.
\]
CITED · The two-rate inversion predates the paper. PROVED · For two admissible pairs whose profiles differ uniformly by at most $\delta$, the diffusivities differ by $O(\delta^{s/(s+3)})$. With independent uniform starts and Bernoulli exit-side data at each rate, fixed positive sample fractions, the expected sup error for diffusivity can be made $O((\log N/N)^{s/(2s+7)})$. Constants depend on the class, rates and fractions.

## Why it works

CHECKED. With reset-free exit time $T$ set $F_i=\mathbb E_x e^{-\lambda_i T}$. The renewal quotient has slope $-q_i'=c_i\exp(-\int_0^x b/D)/F_i^2$ by the Wronskian. The common factor cancels in $z$. Substituting $h_i=-b/D-2F_i'/F_i$ in $F_i''+(b/D)F_i'=\lambda_i F_i/D$ gives the identity. For deterministic stability a primitive of the error in $z$ is $O(\delta)$ by integration by parts against a bounded Lipschitz reciprocal slope. Its $C^{s+3}$ norm is bounded. Interpolate the third derivative.

For a statistical implementation take independent clipped Lipschitz pilots $P_i$ of $-q_i'$ bounded away from zero. On a length-$d$ interval containing the evaluation point use a kernel $K=d^{-3}u^2(1-u)^2Q(u)$ with $u$ the rescaled position. Choose $Q$ of degree at most $s+1$ to reproduce second derivatives on polynomials through degree $s+1$ by the positive weighted Gram system. For left-exit indicator $Y$, subtract the two estimates
\[
 T_i=\int K(\log P_i-1)+\operatorname{average}\big[(K/P_i)'(X)Y\big].
\]
Conditionally the bracket inside the integral becomes $\log P_i-1+(-q_i')/P_i$. Its linear pilot error cancels. With $t=\log N/N$, pilot error $O(t^{(s+1)/(2s+5)})$ from first derivative smoothing on scale $t^{1/(2s+5)}$ and $d=t^{1/(2s+7)}$, the squared error of the pilot times $d^{-2}$ is smaller than $d^s$. Noise costs $O(\sqrt t\,d^{-7/2}+td^{-4})$. Clip the recovered reciprocal to its positive class interval before inversion.

## Limits

Requires independent pilot data, control of pilot derivatives, separated slopes and separated rates. The paper uses grids, clipping and a fallback on bad events. I did not audit the full simultaneous probability bound. It reports no reliable finite-sample improvement in its simulation.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for comparing logarithmic response profiles on two tori. The first test is to derive an identical rough multiplicative factor before differencing, uniformly on the chosen trajectory. Leading perturbative agreement alone does not give the required extra derivative.
