---
name: Zero-sum blocks and the four-part obstruction
does: Decides whether trivial solutions of an invariant system have canonical blocks or a difference collision is unavoidable.
use_when: A construction needs to repeat digits of a solution without changing its equality pattern.
kind: counterexample
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by Boolean closure, ordered difference counting and digit stripping.
source: https://hexagonmath.org/2612.07644v1 §8.2, Lemmas 8.1–8.2, p. 31
found: 2026-12-28
---

## Statement

**PROVED.** Let \(A\) be an integer matrix with total column sum zero. Call a tuple trivial if in every class of equal entries the columns sum to zero over the integers. Either the zero-sum index sets are exactly the unions of parts of a partition, so triviality means constancy on each part, or the columns can be grouped into four nonempty parts with sums \(u,-u,-u,u,\ u\ne0\). In the second case no permutation \(f\) of \(\mathbb Z/n\), \(n>1\), can force triviality whenever both \(Ax\) and \(Af(x)\) vanish modulo \(n\). An integer set in \([0,m)\) having only trivial solutions has size \(s\) with \(s(s-1)\le2(m-1)\).

## Why it works

**CHECKED.** Zero-sum sets are complement-closed. If intersection fails, use the four Venn regions. Otherwise they form a finite Boolean algebra with the indicated atoms. In the obstructed case two distinct ordered pairs of distinct graph points with the same difference solve the four-part system nontrivially. There are \(n(n-1)\) such pairs but just \((n-1)^2\) possible differences, as neither coordinate vanishes. For an integer set only \(2(m-1)\) nonzero differences are available.

**PROVED payoff.** For a finite family in the partition case, a common alphabet \(D\subset[0,B)\cap\mathbb Z,\ B\ge2,\ |D|>\sqrt B\), admitting only trivial solutions modulo \(B\), gives common free sets of size \(|D|^j\) in \([0,B^j)\). Peel off the least digit. Its row sums vanish over the integers by block constancy, so the remaining digits solve the same system. Conversely if the limsup of log maximum free size divided by log interval length exceeds \(1/2\), take a large such interval of length \(m\), and \(B=L(m-1)+1\) with \(L\) the maximum of 1 and all absolute row sums (sums of absolute coefficients). No row can wrap, and some such alphabet exceeds \(\sqrt B\).

## Limits

**CHECKED.** The four groups give an obstruction even if \(u\) vanishes modulo \(n\), since triviality uses integer sums. Absence of the obstruction does not itself supply a large alphabet.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen for noncommuting holonomies. In invariant-system avoidance the boundary exponent \(1/2\) is the first case where the digit amplification stops deciding existence.
