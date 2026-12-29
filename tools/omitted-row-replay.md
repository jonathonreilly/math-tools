---
name: Replaying an adaptive algorithm with rows omitted
does: Bounds how often a short memory state and disclosed rows can predict independent graph constraints.
use_when: Conditioning on a compressed state can correlate hidden rows with later replies.
kind: bound
field: Oracle complexity of convex optimization
status: proved
checked: CHECKED by Codex by an unconditional Gaussian small-ball calculation and a counting argument for replays.
source: https://hexagonmath.org/2612.07647v1 §1.2, Lemma 1.1, p. 7 and §§4.3–4.4, p. 15
found: 2026-12-28
---

## Statement

**PROVED.** Take \(r\) independent rows in \(\mathbb R^n\) with i.i.d. centered Gaussian entries of variance \(1/(400D)\), \(D>0\). Round entries separately with error at most \(\Delta\) to obtain \(A\). For at most \(2^B\) fixed descriptions, each naming at most \(q\le r\) row indices, a measurable decoder may read those rounded rows and auxiliary data independent of the array. It outputs \(k\) pairs \(Y_j\in\mathbb R^n,\ Z_j\in\mathbb R^r\). Given \(M,\eta,\sigma>0\) with \(\sqrt n\Delta M\le\sigma,\ 120\sqrt D\sigma/\eta\le1\), the probability that any description meets all tests
\[
\|Y_j\|_2\le M,\quad
\operatorname{dist}(Y_j,\operatorname{span}\{Y_i:i<j\})>\eta,\quad
\|Z_j-AY_j\|_\infty\le2\sigma
\]
is at most \(2^B(120\sqrt D\sigma/\eta)^{k(r-q)}\).

## Why it works

**CHECKED.** Fix the auxiliary data and the description, without conditioning on its correctness. Expose the named rows. If the length and distance tests pass, the Gram volume of the columns is greater than \(\eta^k\). For each omitted unrounded row the \(k\) projections have covariance \(Y^TY/(400D)\), hence density at most \((20\sqrt{D/(2\pi)}/\eta)^k\). Rounding costs at most \(\sigma\), so one needs a cube of side \(6\sigma\). Multiply over omitted rows, then union over guesses.

**PROVED use.** Guess a common starting state and time, witness positions and an omitted set. Replay several continuations using only the complement, retaining the same tie rule. Correct guesses reproduce a run if no omitted row is needed. For long runs sample the omitted set independently and charge the probability of missing all named rows. If a trial names at most \(r/6\) and \(b\le r/32\), sampling \(b\) without replacement avoids them with probability at least \((3/4)^b\).

## Limits

**CHECKED.** A parity bit of two independent fair bits illustrates the danger. Fixing the true parity and one revealed bit determines the other. A full neighborhood oracle may disclose near-ties, so recording only the winner is insufficient. The paper controls extra rows by offset grids. I did not verify its full threshold or smoothing construction.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No immediate transfer. Conditional Gaussian independence and a replay using few disclosed blocks would both need proof. It may test limitations of a compressed certificate, without bounding the pressure itself.
