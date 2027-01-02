---
name: Parametric reconstruction from a countable time set
does: Realize a family of cylinder laws by one jointly measurable function of a countable observation.
use_when: Disintegration on the full product is unavailable and increments vanish in probability from the right.
kind: construction
field: Probability and measurable categories
status: proved
checked: Codex checked the measurable selection, summability and finite-coordinate argument by hand.
source: https://arxiv.org/pdf/2612.35879v1 §5.2 Prop. 5.4 and Lemmas 5.5–5.7, Thms. 5.10 and 6.3, pp. 32–39
found: 2026-12-26
---

## Statement

PROVED. Let $S$ be standard Borel, $X$ nonempty Polish with compatible complete metric $d\le1$, $I=[0,\infty)$, $D\subset I$ countable dense. Let $s\mapsto P_s$ be a probability kernel on $X^I$ with its cylinder σ-field. For every $s,t$ suppose $E_s d(X_{t+h},X_t)\to0$ as $h\downarrow0$. There is a Borel $g:S\times X^D\times I\to X$ with
$$
g(s,X_D,t)=X_t\quad P_s\text{-a.s. for each fixed }s,t.
$$
Thus the point mass at the reconstructed path is a conditional law given $X_D$. If $V$ is standard Borel parametrizing distinct right-continuous paths with jointly Borel evaluation, a kernel into $V$ inducing these laws exists uniquely iff each $D$-marginal gives mass one to the image of $V$ in $X^D$.

## Why it works

CHECKED. For each enumerated $a\in D$, $E_s d(X_t,X_a)$ is jointly measurable by approximating $t$ on deterministic countable grids from above and using the triangle inequality. Choose the first $a_n\in D\cap[t,t+1/n)$ making this mean $<4^{-n}$. Take the limit of $x_{a_n}$ on the Borel Cauchy set, a fixed value elsewhere. The chance of error at least $2^{-n}$ is below $2^{-n}$. Borel–Cantelli and finite intersections give the joint cylinder identities, including with the conditioning variables. On right-continuous paths the decoder works at every time. Restriction to $D$ is injective there and has Borel inverse on its image by Lusin–Souslin (CITED).

## Limits

The null set may depend on time. A spike at a uniform random time is invisible to every fixed finite observation. The construction provides neither indistinguishability of arbitrary versions nor tightness. I did not check the paper’s monad comparisons or cardinality results.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct gap estimate. For reconstruction of countably many smeared observables one would first need a genuine positive law with right-continuous increments. A distribution requiring time smearing before point evaluation defeats direct use. Untested.
