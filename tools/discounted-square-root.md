---
name: Random walk sampling of complementary square-root filters
does: Sample a signed pair of operator outputs with fewer than two expected block attempts.
use_when: The coefficients of a square-root series form a probability law with infinite mean index.
kind: construction
field: Random walk filtering
status: proved
checked: Codex verified the generating function and stopped work expectation.
source: https://arxiv.org/pdf/2612.37239 §2.3 (10), (13)–(15), PDF pp. 13–15
found: 2026-12-29
---

## Statement

PROVED. Suppose a step on a finite set samples a column of a nonnegative substochastic matrix $P$ as a weighted endpoint with weight in $[0,1]$, with fresh randomness at each call. For $0<\delta<1$ put $A=(1-\delta)P$. A block attempts an independent kill with probability $\delta$ before a step. Stop on killing with weight zero. The following single tagged endpoint has expectation $(Ae_u,(I-A^2)^{1/2}e_u)$ in two output slots, using the power-series square root. Multiply all step weights along a path.
- With probability $1-\sqrt\delta$ take one block in slot one with multiplier $1/(1-\sqrt\delta)$.
- With probability $\sqrt\delta/2$ stay put in slot two with multiplier $2/\sqrt\delta$.
- Otherwise draw $j\ge1$ with mass $d_j=\binom{2j}j/[4^j(2j-1)]$ and attempt $2j$ blocks in slot two with multiplier $-2/\sqrt\delta$.

## Why it works

CHECKED. $\sum d_jz^j=1-\sqrt{1-z}$, so the two signed contributions give the required series. The expected attempts in the last branch are $\sum d_j(1-(1-\delta)^{2j})/\delta=\sqrt{(2-\delta)/\delta}$. Total expected attempts are at most $1-\sqrt\delta+\sqrt{2-\delta}/2<2$.

## Limits

The target already includes the discount. This counts calls, excluding the cost of sampling $j$. Large signed multipliers preclude a uniform variance claim. A nonsymmetric $A$ need not give an isometry. The full branching estimator was not checked.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for separating a slow transfer component from its complement. First bound the bias of replacing a normalized eigenvalue 1 by $1-\delta$ over all steps. At $D$ steps the loss is $1-(1-\delta)^D$. A fixed discount kills the vacuum.
