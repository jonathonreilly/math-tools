---
name: Hidden parity rate behind identical pair histories
does: Construct reversible chains with matching two-switch trajectories and rate histograms but parametrically different diffusivities.
use_when: An inference from local histories ignores which simultaneous moves change transport.
kind: counterexample
field: Probability and transport
status: proved
checked: Codex checked the projected laws, generator and diffusivity by hand.
source: https://hexagonmath.org/2612.07526v1 §§1–3, Theorem 1, pp. 1–2
found: 2026-12-27
---

## Statement

**PROVED** Take κ,γ > 0. On ℤ × {0,1}⁵ let the position X jump by d = (−1)^{X+g₁+⋯+g₄} at rate κ. Independently at rate γ flip a random mask from μ(e) = (1−e)μ₅+eμ₄. Under μ_j pick a uniform pair of the other four with probability 3/4, or all four otherwise. Include j as well with respective probabilities 2/3 and 1/2. Compare e = ε and 1−ε for 0 < ε < 1/2. These counting-measure reversible chains have equal support, equal multisets of outgoing rates at each state, and identical path laws for each pair of switches from a common start. Their limiting variances divided by twice elapsed time are D(e) = κλ/[2(κ+λ)], λ = γe/2. Thus D(ε) ∼ γε/4 while D(1−ε) stays positive.

## Why it works

**CHECKED** Each switch flips with probability 5/8. For two ordinary switches the joint probability is 3/(4·6)+1/4, for a special and ordinary switch it is (3/4)(1/2)(2/3)+(1/4)(1/2), both 3/8. Independent marks therefore couple each pair through time. Swapping labels 4 and 5 permutes mask rates but leaves the particle rule fixed in the comparison. Only μ₄ can change the first-four parity, precisely when 4 and 5 disagree in the mask. For displacement x the generator gives L(xd) = −2(κ+λ)xd−κ and L(x²) = κ(1+2xd). Hence the limiting second-moment slope is κλ/(κ+λ). The mean is bounded since Ld = −2(κ+λ)d and Lx = κd.

## Limits

**CHECKED** Separate pair couplings need not couple the whole family. Pairs involving the particle lack the path guarantee. At e = 0 common support fails. Take time to infinity first. I did not replay the external formalization.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, useful falsifier for pair-based transfer closures. Test a missing parity character on a finite periodic cell before trusting two-link histories. If a derivation actually controls its full transfer action, this counterexample no longer addresses it. No Wilson construction follows.
