---
name: Balanced swap weights for a truncated subset sum
does: Bound the second moment above a threshold by a tail probability and a first moment with explicit finite-population constants.
use_when: The entries have unequal upper and lower caps and an ordinary variance estimate loses the effect of truncation.
kind: bound
field: Sampling without replacement
status: proved
checked: Codex expanded the weighted swap sum and solved for the coefficient of the second moment.
source: https://arxiv.org/pdf/2612.40513#page=13 Lemma 3.1 and (AT), pp. 12–13
found: 2026-12-26
---

## Statement

**PROVED.** Take \(1\le b<M\), real \(z_i\) of sum zero and a uniform \(b\)-set \(S\). Let \(Z=\theta+\sum_{i\in S}z_i\), \(\nu=b(M-b)\sum z_i^2/[M(M-1)]\). Choose \(t>0\) with \(-t/b\le z_i\le t/(M-b)\), and put \(G=t/(M-1)+\nu/t\). Then
\[
 E Z_+^2\le(\nu-\theta G+\theta^2/(M-1))\Pr(Z>0)
       +(G+(M-2)\theta/(M-1))E Z_+ .
\]
Use \(E Z_+^2\ge(E Z_+)^2/\Pr(Z>0)\) for a bound on the conditional mean when the event is nonempty.

## Why it works

**CHECKED.** Set \(a=t/b,c=t/(M-b)\). Weight the exchange \(i\in S,j\notin S\) by \(W=(z_i+a)(c-z_j)\). The two factor sums coincide at \(t+Z-\theta\). Apply the supporting line of the positive part at \(Z\) to \(Z_+-(Z-z_i+z_j)_+\), taking slope zero at equality. On reversal the weight difference is \((a+c)(z_i-z_j)\), so the averaged left side is \(M(a+c)E[(Z-\theta)Z_+]\). The right side is the expectation on \(Z>0\) of
\((t+Z-\theta)[\sum z_i^2+(a+c)(Z-\theta)]\).
Divide by \(a+c\), use \(\sum z_i^2/(a+c)=(M-1)\nu/t\), and move one copy of \(EZ_+^2\) to the left.

## Limits

Negative weights invalidate the supporting-line step. Increasing \(t\) needlessly can weaken the bound. The exact uniform swap symmetry is essential. No downstream certificate computations were checked.

## Tried on

- Yang–Mills (2026-12-26) — No direct use for the Wilson measure. Uniformly sample a fixed number of marked plaquettes conditional on the field if a sampling estimate is needed. Replacing that conditional sample by the physical ensemble loses the reversal identity at the first swap. ARGUED, failed as a direct transfer.
