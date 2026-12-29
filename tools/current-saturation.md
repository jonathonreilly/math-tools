---
name: Exhausting a spectral measure by weak current tests
does: Promote tested current convergence to norm convergence using an independent total mass budget.
use_when: The tests vanish at zero momentum and could miss both a condensate and mass escaping to infinity.
kind: local-to-global
field: Mathematical physics
status: proved
checked: Codex checked the measure domination and both possible losses using a compactification.
source: https://hexagonmath.org/2612.06696v1 §3 current saturation lemma and §4 resolvent argument
found: 2026-12-26
---

## Statement

PROVED in the current lemma. CHECKED abstraction. Let $m_j$ be finite positive Radon measures on $\mathbb R^d$ with masses tending to $\nu(\mathbb R^d)$ for finite positive $\nu$ with $\nu(\{0\})=0$. For a class $F\subset C_0$ vanishing at zero whose uniform closure contains $C_c^\infty(\mathbb R^d\setminus\{0\})$, suppose vectors $a_j(f)$ and $a(f)$ have squared norms $\int|f|^2dm_j$ and $\int|f|^2d\nu$. In the varying Hilbert spaces assume test vectors $J_jP$ indexed by a dense linear space of limit vectors satisfy
$$\|J_jP\|\to\|P\|,\qquad (J_jP,a_j(f))\to(P,a(f)).$$
Then $m_j\to\nu$ weakly as finite measures and $\|a_j(f)-J_jP\|\to\|a(f)-P\|$.

## Why it works

CHECKED. Expand a nonnegative squared distance and optimize over $P$ to get the lower limit for every squared test. On the one-point compactification, each limit dominates $\nu$ away from zero and infinity by uniform approximation of square roots. Its whole mass is already spent there. Thus neither missing point has mass and the squared distances converge. The paper gets the dense class by truncating an inverse Fourier transform and subtracting its residual integral times a fixed bump.

## Limits

CITED in the paper, the sharp depletion formula supplies the upper budget. A nonsharp bound allows an invisible atom. For varying tests or operator norm convergence more uniformity is needed. The static Gaussian limit, moving-drive estimates and order of gas limits were not independently established.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open for checking completeness of a transfer approximation. Test whether a separate upper bound on the full normalized trace matches the mass seen by the retained states. Add a near-vacuum vector orthogonal to them to falsify any argument based on tested convergence alone. A mere common upper bound with slack cannot give the gap.
