---
name: Conditional entropy under data-dependent reveals
does: Differentiate information revealed by a random family of groups even when the groups depend on the hidden word.
use_when: Naming a group could leak the letters one is about to count.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Codex checked the score cancellation, explicit likelihood ratio loss and random-prefix bound.
source: https://hexagonmath.org/2612.05775v1 §9 Revealing a random set of columns
found: 2026-12-22
---

## Statement

PROVED in the paper's word model. CHECKED finite form. Let $X$ have any law on finite words of length $d$. Each word determines disjoint groups $\mathcal G(X)$ of one or two positions. Given $X$, include positions independently with probability $0<p\le1/2$, then independently add each whole group with probability $0<u<1$. Call the union $B$. Let $T$ be an independent random set, $R=B\cup T$, and let $C_u(x,B,T)$ be minus the base-$q$ log conditional probability of $X_R=x_R$ given $B,T$, $q>1$. Then $H(u)=\mathbb E C_u$ satisfies
$$(1-u)H'(u)=\mathbb E\sum_{G\in\mathcal G(X)}[C_u(X,B\cup G,T)-C_u(X,B,T)].$$
Each difference is at least $-\log_q \nu_G(X_G)-4\log_q(1/((1-u)p^2))$, where $\nu$ is the posterior after observing $B,T,X_R$ and the subscript means projection to the realized positions.

## Why it works

The expected derivative of the conditional log likelihood at fixed observations is zero by normalization. Differentiate only the group coins, forcing each on versus off. The unforced comparison sees the off case with probability $1-u$. For any candidate word, adding at most two positions changes at most two local factors in the mask probability, each between $(1-u)p^2$ and 1. Bayes normalization doubles the log cost. This comparison holds pointwise, avoiding the assumption that the observed group is independent of $X$.

To control dependent pairs, let $T$ be the first $t$ positions of an independent uniform permutation with $t$ uniform from 0 through $m-1$, $1\le m\le d$. For alphabets of size at most $q^3$, the expected sum of mutual informations of unordered unrevealed pairs under $\nu$ is at most $3d^2/(2m)$. Each next reveal drops total marginal entropy by at least $2/d$ times that sum in expectation. Telescope from at most $3d$.

## Limits

The likelihood comparison uses disjoint small groups for every possible row. The error may swamp entropy gains for tiny $p$ or small $q$. The paper's final contradiction also needs a separate list-counting estimate, not checked here.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Try adaptive observations of pairs of coarse defects. Check the cost in ordinary entropy units before choosing the alphabet. If masking costs as much as the predicted information gain, or groups overlap unboundedly, discard. No nonabelian signal has been exhibited.
- ARGUED — useful in list-recovery problems where likely coordinate pairs are selected after viewing a word.
