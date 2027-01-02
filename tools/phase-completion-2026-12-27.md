---
name: Completing two oscillatory duals with silent directions
does: Build a decaying finite-action variation with nonzero limiting boundary pairing from two independent quadratures.
use_when: A boundary term oscillates and naive dual test functions have divergent quadratic action.
kind: construction
field: Spectral theory and calculus of variations
status: proved
checked: CHECKED by Codex. Checked the dual-vector completion, radial cancellation and surface normalization.
source: https://hexagonmath.org/2612.10683v1 §3, two active phases lemma. Retitled paper only, original record https://hexagonmath.org/2612.09647v1 withdrawn.
found: 2026-12-28
---

## Statement

PROVED. For $b>0$ and real $f\in H^1_{\rm loc}(\mathbb R^3)\cap C^2(\mathbb R^3\setminus\{0\})$ solving $\Delta f+(1+b/r)f=0$ off zero, put
$J_R(f)=\int_{|x|<R}(|\nabla f|^2-(1+b/r)f^2)$.
Suppose two active harmonic degrees have phases different modulo $\pi$, with phase $\delta_l=\arg\Gamma(l+1-ib/2)-l\pi/2$. Then some smooth real $v$, zero near zero and $O(1/r)$, satisfies $\lim J_R(v)\in\mathbb R$ and
\[
\lim_R[J_R(f+tv)-J_R(f)]=2t+t^2\lim_R J_R(v)
\]
for all real $t$. If $J_R(f)$ converges this is an admissible line of finite signed action.

## Why it works

CITED radial asymptotics. With $\theta=r+(b/2)\log(2r)$, the two-degree projection of $r\partial_r f$ is $P\cos\theta+Q\sin\theta+O(r^{-1})$ for independent vectors $P,Q$. The regular radial branch uses one direction per degree. Choose duals $A_0,C_0$ and two orthonormal silent harmonics perpendicular to all active directions (degree one has room). In coordinates append copies to get $A=(A_0,C_0),\, C=(C_0,-A_0)$. They are orthogonal with equal norm $d$ and preserve all required pairings.

CHECKED. Take $v$ equal to $(A\cos\theta+C\sin\theta)/r$ outside a smooth cutoff around zero. Green's identity gives limiting surface pairing one. The derivative of $J_R(v)$ on the tail equals
$R^{-2}[(1+b^2/4)d^2+\|\nabla_{S^2}(A\cos\theta+C\sin\theta)\|^2]$
because $(\theta')^2=1+b/R+b^2/(4R^2)$. This is integrable.

## Limits

ARGUED. The two finite-dimensional duals can become arbitrarily large near alignment. A convergent action difference alone does not imply finite individual actions. I used the public replacement, without access to the earlier proof or Lean replay.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Exponentially decaying Euclidean modes do not supply this oscillating pair with a conserved quadrature norm.
