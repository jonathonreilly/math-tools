---
name: Symmetric projectors from all local decoder schedules
does: Transfer a frustration-free gap through an isometry while enforcing translation and on-site symmetries.
use_when: A bounded-depth decoder is correct on the whole ground space for every schedule but is asymmetric on excited states.
kind: decay-and-gaps
field: Quantum spin systems
status: proved
checked: Compression, extension of a local coloring and preservation of the gap (Codex, by hand)
source: https://hexagonmath.org/2612.08241v1 §5 equations (5.1)–(5.3) pp. 9–10
found: 2026-12-26
---

## Statement

PROVED. On finite spin tori let $P$ project onto an on-site-symmetry invariant subspace. Suppose $G=\sum g_{x,\alpha}$ consists of translates of positive local contractions with $G\ge\gamma(I-P_G)$, $\gamma>0$, $P_G$ its kernel projection. For every allowed gate schedule $c$, let $D_c$ append product ancillas and apply a unitary circuit, with $D_c P D_c^*=P_G$. Assume fixed depth and range, finitely many translation-covariant gate types, and stage schedules given by all proper colorings of overlapping supports using $\Delta+1$ colors for conflict degree at most $\Delta$. Execute by color. On tori large enough to embed each enlarged dependency box, there is a translation- and symmetry-invariant local projector sum $H$ with $HP=0$, $H\ge\gamma(I-P)$.

## Why it works

Take each box to contain the entire backwards support cone with one gate range to spare. List proper local colorings. CHECKED. Extend any one greedily since at most $\Delta$ colors are forbidden. Thus its local compression $C=D_c^*g_{x,\alpha}D_c$ is independent of the chosen extension and kills $P$ by positivity. Take the projector onto the span of all these ranges and all their symmetry images. A local conjugation is the restriction of a global conjugation on that operator, so every image remains orthogonal to $P$. The projector dominates each contraction. Compare the whole sum to one fixed global schedule to obtain $H\ge D_c^*GD_c\ge\gamma(I-P)$.

## Limits

The entire auxiliary kernel must be accounted for. Encoding only some zero modes does not give the displayed compression identity. The construction changes the Hamiltonian and can increase range considerably. I did not check the paper's marker code, row gap or infinite-plane claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed as a direct route. The new projectors dominate the compressed Hamiltonian. To deduce a gap for the Wilson generator one needs a comparison in the opposite direction on physical scales. A first test is whether any proposed local term annihilates the exact vacuum. A faithful local reduced density forces that positive term to vanish.
