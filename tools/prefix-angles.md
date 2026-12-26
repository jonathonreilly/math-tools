---
name: Excluding resonances for every continuation of a prefix
does: Choose one infinite sequence of waiting counts that passes all retained finite tests even when the trajectory at each cutoff is nonunique.
use_when: Each timing change gives a separated phase difference uniformly over all completions and the number of tests ending at each decision is bounded.
kind: construction
field: Nonlinear waves
status: proved
checked: Codex by hand, the two-witness contradiction and order of quantifiers
source: https://hexagonmath.org/2612.08138v1 §6 All witnesses and a common subsequence, simultaneous finite selection proposition
found: 2026-12-26
---

## Statement

PROVED, abstracted from the selection step. At each node of an infinite rooted tree of finite prefixes, there are $m$ tests due there and more than $m$ available integer successors. Both may depend on the node. For each test, a possible witness under a successor $a$ means any continuation, finite cutoff retaining the test and solution at that cutoff. Associate an angle $x_a$ to each witness, with failure requiring $|\cos x_a|\le\tau$.

For each test assume an angle $\theta$ and numbers $\tau>0,\ 0\le\delta<2\tau$ such that for any distinct successors $a,b$
$$
 |\sin(2(b-a)\theta)|\ge4\tau,\qquad
 \operatorname{dist}(x_b-x_a-2(b-a)\theta,\pi\mathbb Z)\le\delta
$$
for every pair of witnesses under those successors. Then there is an infinite path that at every node prevents failure for every witness under the chosen successor. This conclusion does not assert existence of solutions.

## Why it works

CHECKED. Mark a successor bad for a test if even one witness fails. Two bad successors would give
$$
 4\tau\le |\sin(x_b-x_a)|+\delta
 \le|\cos x_a|+|\cos x_b|+\delta<4\tau .
$$
Each test deletes at most one choice. Choose a surviving successor and recurse. Because the rejection rule quantified over all future witnesses, later choices cannot reopen an earlier test.

CITED in the paper for the full tree. The present application also permits pruning and compares possibly different clipped solutions. PROVED in the paper, inserting a wait in both halves of a mark gives the factor two. Controlling errors across the whole common prefix makes $\delta$ small uniformly in the cutoff. Compactness is used only after selecting the waits.

## Limits

The uniform comparison across different completions is the difficult input. Bounds comparing a solution only to itself at the same cutoff do not suffice. The argument need not be an algorithm for finding bad witnesses. I did not audit the entire clipped-flow comparison.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct application. The coupling path is prescribed and a bad scale can persist for every nearby integer box size. First require an independent separation estimate for a genuinely adjustable phase before trying to thin an admissible sequence.
