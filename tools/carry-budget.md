---
name: Overflow budget for reverse-and-add
does: Bound length gain in a decimal cycle from its end digits alone.
use_when: Variable-width words repeat up to growing runs and internal carries are unknown.
kind: computation-to-proof
field: Digit dynamics
status: proved
checked: Codex kernel-checked the finite transition inequality and telescoping for all periods in work/Carry.lean with Lean 4.33.1.
source: https://hexagonmath.org/2612.05765v1 §4.1 Proposition on the universal carry budget, §4.3 Theorem 4
found: 2026-12-22
---

## Statement

PROVED and CHECKED. Write $h\in\{1,\ldots,9\}$ and $l\in\{0,\ldots,9\}$ for the leading and trailing digit. At each step allow an arbitrary carry $c\in\{0,1\}$ into the leading column. Set $s=h+l+c$, $o=\lfloor s/10\rfloor$, $l'=(h+l)\bmod10$ and $h'=1$ if $o=1$, $h'=s$ otherwise. Any path returning to the same end digits after $p$ steps satisfies $2\sum o\le p$. Thus for any decimal reverse-and-add family with fixed end digits and length $A+m\sum_j c_j$, closure from $m$ to $m+\Delta$ requires $2\Delta\sum_j c_j\le p$ (positive integer run slopes and shift).

## Why it works

Assign 0 to $(1,0)$, 1 to $(1,1),(1,9),(2,1)$, 2 to $(1,l)$ for $2\le l\le8$ and $(2,2),(3,2),(3,3),(4,3)$, and 3 elsewhere. On every allowed edge the potential increase is at most $1-2o$. Sum around the cycle. CHECKED with a Boolean table reduced by the kernel and induction, allowing either incoming bit at every step. For a real word each overflow adds one digit, giving the stated substitution.

## Limits

The Lean result stops at the projected cycle bound. The source then scans digit pairs inward across all phases, guesses the high carry, delays the high output on overflow and buffers the displacement at a junction. Its full period-through-15 exclusion assumes four external reachability predicates. I did not run those searches. A projected cycle need not lift to a word.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A coarse-state cycle certificate would first need a finite projection retaining a nonabelian cost.
- Decimal Lychrel problem (196) — open. This rejects some growing templates, and cannot exclude aperiodic behavior.
