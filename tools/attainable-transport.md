---
name: Entropy transport on attainable tuples
does: Find the minimum total correlation compatible with several prescribed conditional marginals.
use_when: The aggregate output is scored but the coupling can be changed separately at every input.
kind: comparison
field: Information theory and optimal transport
status: proved
checked: Codex checked the support perturbation and the dual signs. Finite linear programming duality is cited.
source: https://arxiv.org/pdf/2612.41194v1, §IV, pp. 31–33, 38–40, (48)–(53), Proposition 2
found: 2026-12-26
---

## Statement

PROVED. On finite sets prescribe input masses \(q_s>0\) summing to one and conditional marginal laws \(p_{si}\) for each of \(m\ge2\) outputs. Let \(P=\sum_s q_s W_s\), varying \(W_s\) over all couplings of the row marginals. Put \(R=\bigotimes_i\sum_s q_s p_{si}\), \(\Omega_s=\prod_i\mathrm{supp}\,p_{si}\), \(\Omega=\bigcup_s\Omega_s\). Then
\[
\min_W D_{\rm KL}(P\Vert R)=
\max_{f,\phi}\left[
\sum_{s,i}q_s\,\mathbb E_{p_{si}}\phi_{si}
-\log\sum_{x\in\Omega}R(x)e^{f(x)}
\right]
\]
over real \(f\) on \(\Omega\), real \(\phi_{si}\) on their supports with \(\sum_i\phi_{si}(x_i)\le f(x)\) for each \(x\in\Omega_s\).

## Why it works

Weak duality follows by tilting \(R\) and averaging the potentials. The product in each row gives a feasible aggregate positive throughout \(\Omega\). CHECKED mixing it at weight \(\epsilon\) into an optimizer with a zero there changes KL by \(a\epsilon\log\epsilon+O(\epsilon)\) for \(a>0\), impossible. Thus \(f=\log(P_*/R)\) exists on the whole attainable set and the partition sum is one. First variation towards every feasible aggregate makes \(P_*\) minimize this linear cost. Each row must minimize separately. CITED finite transport duality supplies attaining potentials.

## Limits

Positivity holds for the aggregate only. Enlarging the support can spoil finite attainment. The optimum is a lower bound on the dependence of a specific physical coupling. I did not check the source's binary numerical comparisons.

## Tried on

- Yang–Mills (2026-12-26) CHECKED diagnostic, failed as an upper certificate. For two identical binary conditional marginals with mean sign ±a in equally likely rows, a coupling with independent aggregate exists for 0 ≤ a ≤ 1/2. Conditional independent copies instead have correlation a². See the short-box test in coverage. This discrepancy persists with exact marginals.
