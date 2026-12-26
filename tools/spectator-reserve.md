---
name: Contact extraction with a disjoint-pair remainder
does: Converts coercivity on the range of a marked contact into a spectral gap and an extensive error allowance.
use_when: A squared local Hamiltonian contains many commuting products and fewer indefinite overlaps.
kind: decay-and-gaps
field: Fractional quantum Hall theory
status: proved
checked: Codex checked the transfer of forms and counting. The paper’s certificate and the large-flux argument were not independently verified.
source: https://arxiv.org/pdf/2612.41373#page=18, equations 32–47 and Theorem 1
found: 2026-12-25
---

## Statement

CHECKED (abstract form). For bounded $B:\mathcal H\to\mathcal K$, $V\ge0$ bounded on $\mathcal K$, let $H=B^*B$ and $D=B^*VB$. For $c,\eta>0$ the form $BB^*\succeq cI+\eta V$ on $\operatorname{Ran}B$ is equivalent to $H^2\succeq cH+\eta D$. In particular the positive spectrum of $H$ lies in $[c,\infty)$.

PROVED (Seidel–Tang). For $N\ge3$ symmetric bosons in the planar Bargmann lowest Landau level, $P_I$ projects the two relative oscillators of triple $I$ to vacuum. With $H=\sum_{|I|=3}P_I$ and $D=\sum_{I\cap J=\varnothing}P_IP_J$ over ordered triples of sites taken in pairs, the paper obtains $c=2/15,\eta=9/125$. Here each $I,J$ is an unordered three-element set. The spherical version uses maximal total spin for each triple and requires sufficiently large flux independent of $N$.

## Why it works

CHECKED. Substitute $f=B\psi$ in the form. Marking the last triple and retaining its centre and spectators gives $B$ after multiplying by $\sqrt{\binom N3}$. Summing spectator contacts for $V$ counts exactly the disjoint choices by symmetry. The positive remainder absorbs errors proportional to $H+D$.

## Limits

CITED. Auxiliary vectors outside the extraction range can introduce null modes. Signed exchanges on overlapping triples require further inequalities and the paper's finite verification. Positivity of each projector alone is insufficient.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, open only if a local decomposition acts on the physical transfer vacuum. Stop if the candidate terms describe a sampler or fail to annihilate the same state. No such decomposition was obtained.
