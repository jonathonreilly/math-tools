---
name: Residual transfer from fast to slow training modes
does: Predict a power-law error floor from the mixing of disconnected modes by the loss metric.
use_when: Log-amplitude coefficients are connected but the quadratic metric couples distant products to local modes.
kind: decay-and-gaps
field: Neural quantum states
status: claimed
checked: Codex solved the forced scalar model and checked the geometric sum. The physical exponent is unverified
source: https://arxiv.org/pdf/2612.35604v1 §III D–F, pp. 8–10, (35)–(50), Appendices B–C
found: 2026-12-26
---

## Statement

ARGUED and tested in the source. In the frozen tangent-kernel approximation with log-amplitude residual $r$, kernel $K\succeq0$ and fixed positive semidefinite loss metric $M$, take $\dot r=-KMr$. The squared residual energy is the squared norm of $v=M^{1/2}r$, with generator $M^{1/2}KM^{1/2}$. In a paramagnetic Ising chain the authors predict a cap of two on the decay exponent when mixing supplies amplitude proportional to the slow rate with order-one modes per logarithmic interval. This is a hypothesis about the spectrum **and overlaps**.

CHECKED sufficient statement. If positive rates $\omega_j=\omega_0 e^{-\gamma j}$, $j\ge0$, $\gamma>0$, carry squared $v$-projections between $c\omega_j^2$ and $C\omega_j^2$ for fixed $0<c\le C$, their energy contribution is $\asymp t^{-2}$ for $t\ge1/\omega_0$. An additional contribution $\asymp t^{-\beta}$, $\beta>0$, gives combined exponent $\min(2,\beta)$.

## Why it works

CHECKED. A fast signal $a e^{-\Omega t}$ driving $\dot y=-\omega(y+ma e^{-\Omega t})$ from zero, $0<\omega<\Omega$, gives $y=-\omega ma(e^{-\omega t}-e^{-\Omega t})/(\Omega-\omega)$. Thus after the initial transient its prefactor is of order $\omega$ for fixed nonzero $ma$ and fixed $\Omega$. In the geometric sum split at the first $\omega_jt\le1$. That term gives the lower bound. The slower tail sums geometrically and the faster terms after multiplication by $t^2$ are bounded by a convergent sum of $O(e^{2\gamma l}e^{-2e^{\gamma(l-1)}})$.

ARGUED. Two far-separated adjacent spin pairs have a high-cost connected four-spin log coefficient. The unlogged amplitude in the metric still carries the product of local contributions. The paper tests this through Walsh modes and the spectrum in the transformed metric.

## Limits

Finite systems with a smallest positive rate eventually decay exponentially on the positive subspace. The triangular forcing calculation alone does not prove the spectral hypothesis for a coupled symmetric system. The paper's coefficient-fit constant, finite-width laws and simulations were not verified.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Useful only as a warning for a variational search. Replace the optimization metric while fixing the transfer operator. If the observed rate follows the metric it is unsuitable evidence for a physical gap.
