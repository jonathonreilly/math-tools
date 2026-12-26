---
name: Extending a variational slope to the selected orbit
does: Selects a zero-free vector whose entire normalized closed orbit satisfies a convex slope inequality.
use_when: A constraint is nonlinear and closed but each individual orbit direction permits a short feasible step.
kind: local-to-global
field: Banach spaces of analytic functions
status: proved
checked: Codex derived the orbit extension and separation constant
source: https://hexagonmath.org/2612.08076v2 §§2 and 4, separation proposition and selection lemma
found: 2026-12-26
---

## Statement

**PROVED** for shift orbits. **CHECKED** abstract version. In a Banach space let $F$ be nonempty closed, $u\in F$, $J$ continuous convex and nonnegative, $c>0$. For each $v\in F$ let $H_v$ be any set of directions $h$ for which $v+th\in F$ for some $0<t\le1$. There exists $v\in F$ such that
$$J(v)+c\|v-u\|\le J(u),\quad J(v)\le J(y)+c\|y-v\|\quad(y\in v+\overline{H_v}).$$
For a Banach space of holomorphic functions on the disk with continuous inclusion into compact-open convergence and a unital algebra of bounded multiplication operators with bounded analytic symbols, take a closed invariant subspace containing a zero-free function. Let $F$ be its zero-free functions normalized at $a$ to one. The second bound holds for every normalized vector in the selected generator's closed algebra orbit.

## Why it works

**CHECKED.** Apply Ekeland's principle (CITED and rederived in §2) on $F$. Test at the short step, bound the convex value by $(1-t)J(v)+tJ(v+h)$ and cancel $t$ before taking closure. For the application, Hurwitz and normalization give closedness. If $h=mv$ and $h(a)=0$, choose $t\|m\|_\infty<1$. Subtract the value at $a$ times $v$ from orbit approximants to get the required directions. For $J(x)=\|x-g\|$, $c=1/2$, the triangle inequality gives $\|v-g\|\le3\|y-g\|$. Thus a normalized $g$ with an interior zero lies outside this orbit.

## Limits

**ARGUED.** The feasible step may shrink with each multiplier. The conclusion is for the selected orbit only. The later Cantor construction and the authors' formalization were not checked.

## Tried on

- **Yang–Mills (2026-12-26), untested.** A variational choice of normalized boundary density might permit bounded multiplicative variations. First check closure under limits and that the chosen orbit contains the prescribed Wilson density. Loss of strict positivity at the boundary defeats the straightforward choice of $F$.
