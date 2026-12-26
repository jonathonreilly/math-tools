---
name: Gaussian risk identifies bounded laws and can miss unbounded ones
does: Recover a bounded scalar input up to isometry from sparse Gaussian risks and delimit failure for unbounded inputs.
use_when: The data consist of optimal denoising errors at many signal strengths or of their full weak-signal asymptotics.
kind: rigidity
field: Estimation theory
status: proved
checked: CHECKED by hand the risk integral, residue, tail identity and diagonal separation. Global zero tracking and the reported formalization were not replayed.
source: https://hexagonmath.org/2612.08122v1 Theorems 1.1–1.2, §§2–10 and formalization report §11 | https://arxiv.org/html/2612.27963v1 Theorems 1–2, §§1.4, 2–3 and 7 (earlier results, CITED)
found: 2026-12-26
---

## Statement

PROVED for bounded real $X,Y$. For $Z$ independent standard normal let $M_X(s)=E[(X-E[X\mid\sqrt{s}X+Z])^2]$. The following are equivalent.

1. $Y$ has the law of $b\pm X$ for a constant $b$ and fixed sign.
2. The risks agree for all $s\ge0$.
3. They agree on some infinite bounded subset of $(0,\infty)$.
4. On one sequence $s_k>0$ tending to zero, $M_X(s_k)-M_Y(s_k)=o(s_k^n)$ for every integer $n\ge0$.

For incongruent bounded laws there are $n\ge0$ and $\delta>0$ giving $|M_X-M_Y|\ge s^n$ throughout $0<s<\delta$.

CITED earlier results retained from the library. In the finite versus compact support case, *any* infinite positive set suffices, even one escaping to infinity. For unbounded support there exist incongruent centered unit-variance countably supported laws with identical risk for every positive strength.

## Why it works

CHECKED. For law $\rho$, set $F(T,z)=\int e^{Tx^2/2+zx}d\rho(x)$. Conditional moments give $M(s)$ as the Gaussian $N(0,s)$ average of $(F_{zz}-F_z^2/F)(-s,z)$. The [period argument](gaussian-periods.md) applied after reflection pairs the weighted derivatives at the zeros. At a simple zero the residue is $-e^{z^2/(2T)}F_z$ with $T=-s$.

PROVED. A multiple zero splits according to Hermite roots. Continue the identities to positive $T$. With endpoints shifted to $\pm K$, [balancing](balanced-variance.md) and passage estimates settle each zero near $a(T)+i(n+1/2)\pi/K$. Matching weights and critical values gives infinitely many common indices unless the laws are already congruent. Transform the signed tail $f(x)=P(X\ge x)-P(Y\ge x)$ by the same kernel against $f(x)\,dx$ to get $G$. Integration by parts gives $F_X-F_Y=TG_z+zG$. The critical values force nearby zeros of $G$. A [single lower sine mode](moving-mode.md) between conjugate zeros gives exponential relative decay. With isolated endpoints a pure exponential of this size is impossible for that density. Otherwise compare two indices with the same winning parity. The surviving term has size comparable to the integrable spread $v$ but derivative $O(v^2+e^{-cT})$, impossible at tail maxima when $v$ decays subexponentially.

CHECKED. Failure of the lower bound would give $s_k<1/k$ with discrepancy below $s_k^k$, implying item 4. CITED counterexample mechanism. Scaling translates $e^xM(e^x)$ horizontally. Exchanges of equal cluster masses, with low moments matched and clusters far apart, tune different signal scales.

## Limits

ARGUED. No uniform separation exponent or reconstruction stability follows. The bounded result does not settle observations tending only to infinity for two arbitrary compact laws. CITED the older construction and its smoothing caveat from the existing library entry, without rechecking that preprint. The authors report Lean verification of the new numbered statements in §11.

## Tried on

- Yang–Mills mass gap (2026-12-18, revisited 2026-12-26) · ARGUED, failed as an unrestricted inverse principle. Bounded plaquette marginals fall in the injective regime up to congruence, yet equal one-site laws permit independent spins or a single shared spin. Their correlations already disagree. A positive pin estimate needs size control, and this inverse result supplies no cutoff-uniform modulus.
