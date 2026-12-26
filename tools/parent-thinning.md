---
name: Logarithmic cost from a rare parent alternative
does: Replace a singular survival derivative by an integrable bound using an option already present in the ensemble.
use_when: Rare parent events have the same exterior as the child events and comparable response weights.
kind: multiscale
field: Random media and interpolation
status: proved
checked: Integrated the cap and checked which conditioning preserves the parent probability (Codex, by hand)
source: OpenAI 261 [§6, interior envelope and §7, parent alternative and thinning](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in a hierarchy. CHECKED abstract version. At survival parameter $0\le\theta\le1$, let $F(\theta)$ be the nonnegative expected energy and $Z(\theta)$ its exposed mass. Assume bounded $F$, $Z\le2F$, and

$$
 Z\le\theta K F+c\theta B,\quad K\ge2,\quad B\ge0 .
$$

If the absolutely continuous expected cost $G$ of a test satisfies $-G'\le A(B+\epsilon Z/\theta)$ almost everywhere, with $A,\epsilon\ge0$, then on any pass from $v$ down to $u$ in $[0,1]$,

$$
 G(u)-G(v)\le A\big[(1+c\epsilon)B+
 \epsilon(2+2\log(K/2))\sup F\big].
$$

For successive passes with $G=F$ and no intervening increase, if the coefficients of the supremum sum to $\delta<1$, take a common supremum to bound it by the initial cost plus all additive errors, divided by $1-\delta$.

## Why it works

PROVED mechanism. Freeze exterior data and shared labels, leaving the parent selector undecided. For each source suppose a nonnegative envelope of conditional mean at most $L\rho$ covers every competing internal choice simultaneously. Attach independent survival marks to all $m$ child slots, independent of the envelope. A surviving contribution requires a successful mark, so costs at most $m\theta L\rho$. If an active parent has conditional probability at least $q>0$ and conditional mean response at least $l\rho$ given activation, its actual contribution to current energy is at least $ql\rho$ for $l>0$. Use common nonnegative source weights and count each parent term at most once. This gives $K=mL/(ql)$ up to fixed comparison factors. In the paper $m=9$. Moving data to a parent center first costs squared oscillation times incidence, charged to $c\theta B$.

CHECKED. Divide by $\theta$, keep the additive term outside the minimum, and split $\int_0^1\min(K,2/\theta)d\theta$ at $2/K$. This is where an exponentially expensive comparison becomes logarithmic.

## Limits

ARGUED. Conditioning on the existence of an active child can set $q=0$. Bounds for each fixed mask in expectation need not supply the common envelope. An error $B$ without $\theta$ in the cap may restore the singularity. I did not verify the full construction of comparable parent and child impedances.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. In a random block decomposition keep the option to close the whole parent in the same conditional Wilson integral. On two scales, test whether a single nonnegative boundary weight dominates every child mask and is lower-bounded on the parent option with the exterior fixed. If the parent has zero conditional probability, or $\epsilon\log K$ is nonsummable along the refinement, stop.
