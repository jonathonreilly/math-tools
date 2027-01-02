---
name: Opposite-parity Poisson coupling by last deletion
does: Make two word endpoints collide with exact uniform probability even in a noncommutative finite group.
use_when: The same independent random generators recur in a word and parity leaves unresolved dependence.
kind: comparison
field: Random walks on groups
status: proved
checked: Codex · integrated the two conditional densities and checked prefix cancellation
source: https://hexagonmath.org/2612.09397v1 §2, opposite parities and pair collisions
found: 2026-12-29
---

## Statement

PROVED · Couple rate-one Poisson lists on $[0,\lambda]$, $\lambda>0$, conditional on opposite parities. On ordered $j$-point simplices, $j\ge1$, draw the longer list with density
$$\frac{\sinh t_j\ \text{for even }j,\quad\cosh t_j\ \text{for odd }j}{\sinh\lambda\cosh\lambda}$$
meaning use the indicated numerator. Delete its final point for the shorter list. Generate independent pairs for $k$ labels, sharing the same signs at shared points. Signs are independent of the iid uniform generators $Z_i$ of a finite group of order $n$. Fix the lists and signs with distinct times across labels. For bit vector $b$, use list parity $b_i$ for each label and multiply the resulting $Z_i^{\pm1}$ in time order to obtain $F(b)$. For any distinct $b,b'$ the probability of equal endpoints is $1/n$.

## Why it works

CHECKED · A particular list contributes as the longer one and through all possible appended points. Integrating the next density from its last time to $\lambda$ and adding its own gives $1/\cosh\lambda$ or $1/\sinh\lambda$ respectively, including the empty list by integration. In two words cancel the common prefix. The first unshared point is the last possible appearance of its label. Given all other generators the equality has one solution. Hence for deterministic complex $c_b$ and uniform law $\pi$,
$$E\,n\|\sum_b c_b(\delta_{F(b)}-\pi)\|_2^2=(n-1)\sum_b|c_b|^2$$
with counting norm. Large atoms can be removed before using this equality.

## Limits

Images need not be individually uniform. Sampling generators without replacement would require an extra argument. I did not verify the uniform mixing profiles.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use. An exact exposed Haar variable could kill a mixed word, but conditional Wilson link density is generally nonuniform. The same argument works for abelian groups.
