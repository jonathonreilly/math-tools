---
name: Two inward clips for segment tests
does: Decompose a tail into two perturbations with quadratic cost and no new support.
use_when: A single path crossing a cut creates a first-order cross term of unknown sign.
kind: construction
field: Banach space geometry
status: proved
checked: CHECKED by Codex by shortening the head and optimizing the paired tests.
source: [Paired extension, common shift](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Asymptotic-midpoint-uniform-convexity-and-unbounded-diamond-distortion-in-a-reflexive-tree-space-September-27-2026/build/sections/paired.tex) · [Cumulative clipping and paired tests](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-lenses-in-segment-spaces-September-27-2026/build/sections/clipping.tex#L1-L212)
found: 2026-12-22
---

## Statement

PROVED · On a countable rooted forest with finite ancestor chains, let $\rho(u)^2$ be the supremum of $\sum_I(\sum_{v\in I}u_v)^2$ over finite families of disjoint nonempty ancestor intervals. Take real finite tests $f,v$ respectively on and off a finite ancestor-closed set $H$. For each $s>0$ there exist $h_1,h_2$ supported on $\operatorname{supp}v$ with
$$
h_1-h_2=v,\quad \rho(h_i)\le\rho(v),\qquad
\rho(f+sh_i)^2\le\rho(f)^2+3s^2\rho(v)^2.
$$
Consequently in the closed span of the coordinate evaluations in the dual of the completed test space, for $x$ on $H$ and $y$ outside,
$$
(\|x+y\|+\|x-y\|)/2\ge\sqrt{\|x\|^2+\|y\|^2/12}.
$$
The clipping paper treats the finite-height forest and infinite word tree. CHECKED · The same finite argument below uses only the forest conditions stated here.

## Why it works

At a first exterior vertex $g$ let $V(w)=v([g,w])$, $m_g=\max_{w\ge g}|V(w)|$. Disjoint maximizing prefixes give $\sum m_g^2\le\rho(v)^2$. Set $\sigma$ opposite the sign of the shortest head suffix ending at the parent with absolute sum at least $s m_g$ (arbitrary if absent or $m_g=0$). Take successive differences of $\sigma(\sigma V)_+$ and $\sigma(-\sigma V)_+$, starting at zero. Both scalar maps are contractions, so each interval sum shrinks in magnitude and zero increments stay zero.

For head sum $A$ and clipped prefix $B$, charge positive $2sAB$ with $|A|\le sm_g$ to $2s^2m_g^2$. Otherwise for a positive product the chosen suffix $C$ is proper, opposite $A$. Simply keeping the preceding piece gains $(A-C)^2-A^2\ge2s|A|m_g$. Cuts are on distinct intervals. Pure tails cost $s^2\rho(v)^2$. Test opposite endpoints on the two extensions of norming unit tests and optimize $(\|x\|+s\|y\|/2)/\sqrt{1+3s^2}$ at $s=\|y\|/(6\|x\|)$, using limits at zero. Ancestral restrictions are contractive by cutting intervals, so finite tests suffice.

## Limits

The first manuscript instead adds the same gate value $\sigma m_g$ to $\pm v$, using threshold $2sm_g$. This gives difference $2v$ for cost $12s^2$ on unit inputs and can enlarge support. Both arguments need nested suffixes. Neither controls one chosen endpoint alone.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. A loop can re-enter a block. Two disjoint crossing pieces charged to the same prefix would invalidate the budget. A spanning-tree reduction must still control omitted plaquettes.
