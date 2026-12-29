---
name: Translation descent through a silent cut
does: Exclude all winning openings on a self-similar ray by certifying omitted replies on descendants.
use_when: A move deletes translates of a fixed set and leaves finitely many survivors.
kind: local-to-global
field: Combinatorial games
status: proved
checked: CHECKED by Codex by induction and explicit pairing when both generators at the ends are even
source: https://hexagonmath.org/2612.09584v1 pp. 6–7, equation (4) and silent cuts
found: 2026-12-28
---

## Statement

**PROVED.** On subsets of the nonnegative integers play normal play, a move \(i\) erasing \(i+S\) for a cofinite additive submonoid \(S\) containing zero. On a class closed under moves in a retained set \(b+U\), let \(Q\) be its surviving indices in \(U\). Suppose an exact function \(e(Q)\) says whether any omitted move wins. On finite positions the player to move loses iff
\[
 L(Q)=\neg e(Q)\ \land\ \bigwedge_{i\in Q}\neg L(Q\setminus(i+S))
\]
is true. For the whole ray, if for some \(b>0\) no move below \(b\) wins on any descendant reached using only moves at or above \(b\), including the start, there is no winning opening.

## Why it works

**CHECKED.** Translation preserves differences. Split the options and induct on retained size. Every opening has a finite follower. With \(U=\mathbb N_0\) and zero exit bit a least winning opening \(x\) would give another at \(x-b\) on the identical ray. For generators an interval with even endpoints, every odd element of \(S\) has both neighbors in \(S\) by changing one odd summand. Adjacent pairs starting at even indices can be answered by the mate when the least positive generator exceeds one. Their two deletion sets together remove full pairs.

## Limits

An omitted strip has to stay intact under retained moves and attacks on it need their own answer for the paper's implementation. A test only at the start is insufficient. I did not replay the formal classification.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No use seen. The recursion uses binary win/loss and exact one-way deletion. Wilson integration preserves neither.
