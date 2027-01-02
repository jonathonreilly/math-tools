---
name: Five-lag uniqueness by a rank budget
does: Identify a normalized two-channel spectral measure of total rank at most four from five arbitrary positive lags.
use_when: Exact matrix exponential moments are available but support points can coincide and the coupling may be deficient.
kind: rigidity
field: Inverse Markov problems
status: proved
checked: Codex · verified the nullspace projective argument and rank exhaustion
source: https://hexagonmath.org/2612.09414v1 §11, five distinct positive lags
found: 2026-12-29
---

## Statement

PROVED · For a finite atomic measure on the real line with real symmetric positive semidefinite $2\times2$ weights $W_x$, $\sum W_x=I_2$ and $\sum\operatorname{rank}W_x\le4$, five distinct positive values of $t$ and their matrices $\sum e^{tx}W_x$ determine the measure.

## Why it works

CHECKED · Include $t=0$. The six evaluation rows have any six columns independent by repeated Rolle after dividing out the smallest exponential. A nonzero difference therefore uses seven or eight nodes and total rank at most eight. With seven nodes its matrices are proportional by nullity one, hence rank one. With eight, each has rank one and equals $a_i X+b_i Y$ for a nullspace basis $a,b$. Two coincident projective ratios or a zero pair would give a nonzero null vector supported on six nodes or fewer. Thus $\det(sX+tY)$ has eight projective zeros and vanishes identically. Two independent real rank-one symmetric matrices have nonsingular sum, forcing one common rank-one line.

At least four differences point the same way along this line. On the larger side the four positive weights must each contain that line in their range. This spends the entire rank budget and contradicts their full-rank sum.

## Limits

Exact finite rank is essential. The paper uses positivity of a spectral representation as an input. This argument neither tests physical transition rates nor gives stability. I did not verify the separate computer-assisted quartic classification.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Failed as a full-spectrum test. The transfer operator has no supplied rank budget. Even six scalar moments on a grid allow opposite signed perturbations supported on seven nodes by the same nullity count. A few correlators cannot certify exclusion of a slow tail without new information.
