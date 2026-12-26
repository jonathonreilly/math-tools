---
name: Two-direction descent from a zero boundary
does: Rule out nonnegative excess by switching from a sliding line to a fixed coordinate at a measurable threshold.
use_when: Two different negative rates apply in complementary regimes and one regime persists after the switch.
kind: rigidity
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by perturbing the switching time and checking the exceptional sections
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-local-smoothing-for-the-three-dimensional-wave-equation-September-24-2026/paper.pdf §9, two-direction descent and differential contradiction
found: 2026-12-22
---

## Statement

**PROVED** On $0<t<1,\ 0<v<t/2$ let $E\ge0$ be locally Lipschitz with zero trace as $v\uparrow t/2$ for each $t$. Let $m$ be measurable, nondecreasing in $t$ at almost every fixed $v$. For $c>0,q\in\mathbb R$ the following cannot both hold almost everywhere on their indicated sets,
$$
 E_t+\tfrac12 E_v\le-c\quad(m\le q),\qquad
 E_t\le-c\quad(m\ge q).
$$

## Why it works

**CHECKED** Fix $0<t_0<t_1<1$ and $T=t_1-t_0$. By Fubini choose a good line $v=t/2-\delta$ in the domain starting with $E_0<cT/2$. If the upper regime $m>q$ has zero time measure there, integrate to a contradiction. Otherwise use its first essential occurrence $\tau$. Integrate up to $\tau$ and choose $t_*>\tau$ arbitrarily close in the upper regime with a good vertical section at $v_*=t_*/2-\delta$. The affine map to $v_*$ takes null sets to null sets in both directions. Freeze $v$ now. Monotonicity keeps the upper regime. The endpoint is bounded by $E_0-cT+(B+c)(t_*-\tau)$ for line Lipschitz constant $B$, strictly negative for close enough $t_*$.

## Limits

**ARGUED** Following an arbitrary exceptional characteristic or switching exactly at a nonregular threshold is unjustified. The conclusion needs a strict rate and persistent regime. I did not verify the wave-specific inequalities supplying these signs.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), worth testing as a contradiction scheme for a nonnegative pressure excess on two scales. Check the zero edge against actual partition data first, then the sign at fixed width. A finite upper anchor alone gives no zero edge. Any strict dynamical sign must distinguish the weak abelian case.
