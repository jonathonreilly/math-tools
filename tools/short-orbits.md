---
name: A large cyclic set sparse on every short orbit
does: Finds many residues with at most two visits per short progression, uniformly over step and translation.
use_when: Averaging over translated labels must leave every short orbit almost collision-free, including steps of small additive order.
kind: construction
field: Additive combinatorics in analytic number theory
status: proved
checked: Codex checked the no-carry argument, the wraparound inequality and the short-order exception. No full arithmetic application checked.
source: https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf Part III, Theorem III.3.1, pp. 70–71
found: 2026-12-22
---

## Statement

PROVED in this finite form. Let integers $S,D,L\ge2$, $B=4LD$, $n\ge4LB^S$. There exists $T\subset\mathbb Z/n\mathbb Z$ represented by integers $0<s<n/(4L)$ with $|T|\ge D^{S-2}/S-1$. For any translate of $T$ and any progression of step $h$ in the cyclic group, at most two of any $L$ consecutive terms belong to the translate if $\mathrm{ord}(h)>4L$. For order at most $4L$ the whole orbit has at most one **distinct** point there.

## Why it works

PROVED. Among $D^S$ vectors with digits $0,\ldots,D-1$, pigeonhole their squared lengths into fewer than $SD^2$ values. Keep one sphere, encode the digits in base $B$, and remove zero. CHECKED any integer relation $j(s_2-s_1)=i(s_3-s_1)$ with nonzero distinct $i,j$ of magnitude at most $L$ holds digitwise. The lowest nonzero coefficient cannot be divisible by $B$ since its absolute value is below $2LD$. This would put three distinct points of a sphere on one line.

For visits at indices $a<b<c<a+L$, eliminate the step to get that relation modulo $n$ with $i=b-a,j=c-a$. The absolute discrepancy is less than $n/2$, so the congruence is exact. Large order makes the three points distinct. At small order $m$, two visited values instead satisfy $n\mid m(s_1-s_2)$ with magnitude less than $n$.

## Limits

Small order permits repeated visits to the same point. For fixed $S$ choose $D=\lfloor (n/(4L))^{1/S}/(4L)\rfloor$ when this is at least two. This gives an explicit density tradeoff. The sphere construction is classical. The extra requirement here is control of every translated short cyclic orbit at once.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. A sparse probe set need not see the low-lying neutral modes.
- Progression-free sets (2026-12-22) — PROVED a simultaneous bound for a bounded family of ratios. It supplies no improvement to the best density for one fixed ratio.
