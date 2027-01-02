---
name: Real Laplace tail test for a Hermite expansion
does: Characterize a finite-order chi-squared expansion of a normalized sum by a one-dimensional tail integral.
use_when: Conditioning gives independent variables of finitely many types and rare exponential tilts may defeat a local expansion.
kind: bound
field: Probability
status: proved
checked: Codex checked the transverse width, scaling and mixture inequalities.
source: https://arxiv.org/pdf/2612.37508v1 pp. 2–5 and 16–18, Theorems 1–2, equations (4.42)–(4.51)
found: 2026-12-31
---

## Statement

PROVED. On each cell of a fixed finite partition of positive probabilities, the real $X_j$ are conditionally independent, centered, variance one and drawn from a fixed finite list of laws $Y_a$ (lists may depend on the cell). Within that cell assume each type frequency tends to $\pi_a>0$, $M_a(t)=E e^{tY_a}$ satisfies $\sup_{\mathbb R}e^{-t^2}M_a(t)<\infty$, and some $S_m=m^{-1/2}\sum_{j\le m}X_j$ has conditional density ratio in $L^2(\gamma)$ for standard Gaussian $\gamma$. Choose $\delta>0$ below the modulus of every nonzero real root of $\sum_a\pi_a\log M_a(t)=t^2$ across cells (finitely many, possibly none).

For integer $q\ge1$, let $H_k$ have exponential generating function $e^{xz-z^2/2}$. The following conditions are equivalent for **unconditional** expectations.
$$\chi^2(S_n,\gamma)=\sum_{k=3}^{3q}(E H_k(S_n))^2/k!+O(n^{-q-1}),$$
$$\int_{|t|>\delta}(e^{-nt^2} E e^{t\sqrt n S_n})^2\,dt=O(n^{-q-3/2}).$$
Here $\chi^2$ integrates the squared deviation of the density ratio from one.

## Why it works

PROVED. The Hermite tail is the Gaussian area norm squared of the Taylor remainder of $G(z)=E e^{zS_n-z^2/2}$. Restricting this Fock norm to the real line gives necessity. Conversely Taylor control covers the central disk. The initial density and positive type frequencies suppress the exterior except near real contacts. A region of strict excess already violates the test.

CHECKED. At $z=\sqrt n(u+iv)$ the area Jacobian is $n$. On compact tilts, positive variance and bounded fourth moments give each squared tilted characteristic function $\le e^{-cv^2}$ near zero by expanding the cosine of the difference of two copies. Integration costs $O(n^{-1/2})$, leaving $\sqrt n$. For nonnegative cell transforms $B_i$, $p_{\min}\sum p_i B_i^2\le(\sum p_iB_i)^2\le\sum p_iB_i^2$ by keeping diagonal terms and Jensen.

## Limits

No uniformity for vanishing cell weights. I did not rederive the central Taylor estimate or global localization. A cumulant match alone misses distant contacts.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, failed as stated. Conditioning on exterior links leaves a continuum of environments with different variances. This does not control a torus pressure ratio.
