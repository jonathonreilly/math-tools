---
name: A finite disagreement component exhausts the excitation
does: Detect a complete finite constrained excitation by local cut inequalities alone.
use_when: Two infinite spin configurations differ across a selected bond and relative energy is available only on finite sets.
kind: rigidity
field: Zero-temperature Ising systems
status: proved
checked: Finite-component implication by hand (Codex)
source: https://hexagonmath.org/2612.08044v1 §12, proof of Theorem C(a)–(c), pp. 27–28
found: 2026-12-26
---

## Statement

PROVED implication. On an infinite connected locally finite graph with real edge weights $J$, let spin configurations $\alpha,\beta$ (modulo global sign) have opposite products on edge $b$. Set $E_\gamma(S)=\sum_{xy\in\partial S}J_{xy}\gamma_x\gamma_y$, with $\partial S$ the edge boundary. Assume for every finite nonempty $S$ that $E_\alpha(S)>0$. If $b\notin\partial S$ require $E_\beta(S)>0$. Otherwise require $E_\alpha(S)\ge F,\ E_\beta(S)\ge-F$ for a fixed $F>0$, with equality in the first bound only when flipping $\alpha$ on $S$ gives $\beta$. Any finite connected component $D$ of either sign of $\alpha_x\beta_x$ is then the whole sign class. It cuts $b$ and uniquely minimizes $E_\alpha$ among finite cuts through $b$.

## Why it works

CHECKED. Every boundary edge of the component reverses its product. Hence $E_\beta(D)=-E_\alpha(D)<0$, forcing $b\in\partial D$. The two constraints squeeze the energies to equality. The equality case gives the full flip. Any other minimizing set must give the same flip and hence is identical or complementary. The complement is infinite.

## Limits

In the source the inequalities come from consistent excitation minima and absence of ties. I did not rederive those infinite-volume inputs. A finite component need not exist.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. A continuous gauge configuration has no two-sign partition with exact reversal of every crossing energy.
- Edwards–Anderson droplet geometry (2026-12-26) — ARGUED. Test whether both disagreement classes can be entirely infinite. This implication is silent in that case.
