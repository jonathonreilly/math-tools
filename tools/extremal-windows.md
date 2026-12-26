---
name: Extremal windows and dyadic rank propagation
does: Turn exact repetition of two signed windows and sparse rank bounds into rank one at every scale.
use_when: An integer Euler characteristic can cancel while an unsigned rank obeys a doubling inequality.
kind: rigidity
field: Filtered Floer theory
status: proved
checked: Codex checked the abstract two-window argument and the dyadic hitting step.
source: https://arxiv.org/abs/2612.40146 §5 pp. 34–36, Lemma 5.1 and (5.3)–(5.5)
found: 2026-12-26
---

## Statement

PROVED mechanism, CHECKED abstract form. Let $r\ge0,\chi$ be integer-valued on $(0,\infty)$, locally constant off a locally finite exceptional set, taking left limits there. Regular points halve to regular points. Suppose $r=1$ near zero, $|\chi|\le r$ and $r(u)\le r(2u)$ for regular $u,2u$. Assume $r\le b<\infty$ on an increasing unbounded sequence of regular points with bounded gaps. For any two positive regular $s,t$ suppose there is another such sequence $C$ (possibly depending on the pair, no rank bound assumed) with
\[
r(C)=\chi(C),\quad \chi(C+u)-\chi(C)=\chi(u)-1 \quad(u=s,t).
\]
Then $r\equiv1$.

## Why it works

CHECKED. A regular interval of constancy dilated by $2^k$ eventually exceeds the gap bound beyond the first sample. Halve a sample back into the interval to get $r\le b$ there. Repeated halving toward zero gives $r\ge1$. The bounded integer $\chi$ now attains its extremes at regular points. Repeat the two extremal windows at the same $C$. Maximality forces $\chi(C)\le1$ and minimality forces $\chi(C)\ge1$. Repeat the interval argument with $b=1$ on these new samples.

PROVED application. A product involution gives the rank inequality via a CITED Smith theorem. Choose common iteration shifts divisible by twice every required iterate times a common torsion order. Local homology then shifts by even degrees, and the small action offsets preserve both window counts.

## Limits

Separate sequences for the two extremes do not squeeze the same value. Rank equals Euler characteristic at selected samples only because odd contributions there are excluded. I did not check the Floer compactness or iteration inputs.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for bare dyadic propagation. A defect constant at $1/70$ obeys $\Phi(2D)\le70\Phi(D)^2$ with equality yet never passes $1/100$. One would need an independent recurrence or strict drift and uniform control of interpolation between integer sides.
