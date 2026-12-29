---
name: Uniform orbit bounds from the initial slope of a moving arc
does: Weak fiber weights and a semipositive metric bound translated lifts locally uniformly in the starting point.
use_when: A quotient metric takes a supremum over a noncompact torus and a nearby starting point might escape under a varying cocharacter.
kind: bound
field: Geometric invariant theory
status: proved
checked: CHECKED by Codex for the weight convention, difference of ample lifts and convexity inequality
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-anticanonical-metrics-on-klt-pairs-and-torus-quotients-September-26-2026/build/source/sections/quotient.tex#L7-L34 (§ on the weight convention) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-anticanonical-metrics-on-klt-pairs-and-torus-quotients-September-26-2026/build/source/sections/quotient.tex#L101-L183 (§ on translated lifts and the quotient metric)
found: 2026-12-26
---

## Statement

**PROVED in the anticanonical setting, stated with the hypotheses used in the proof.** Let $T=(\mathbb C^*)^r$ act algebraically on a smooth complex projective variety, and $L$ be linearized with a smooth semipositive metric invariant under the compact torus. Assume $J,J+L$ are both equivariantly very ample for some $J$. On an invariant open $U$ suppose the fiber weight $w_L(x,\lambda)$ at $\lim_{\tau\to0}\lambda(\tau)x$ is nonnegative for every integral cocharacter and $x\in U$, using $\tau^w$ on vectors. For every local nonvanishing holomorphic frame $l$ at $x_0\in U$,
$$
 \sup_{t\in T}|t\cdot l(x)|_h
$$
is locally bounded above near $x_0$ and bounded away from zero on a smaller neighborhood. The same holds for positive tensor powers.

## Why it works

**PROVED.** For an algebraic frame, a pole in the closure of the action graph would give an arc $x(s)\to x_0$ and meromorphic $t(s)$ escaping to infinity in the projectively compactified line. Factor the torus arc as $\lambda(s)$ times an invertible holomorphic arc. Absorb the unit into the initial data. For rational $a\in[0,1]$ let $b(a)$ be the order of the translated lift at rate $\lambda(s^a)$, normalized after ramification.

**CHECKED.** The weight $-\log|\lambda(s^a)l(s)|^2$ is convex in $a$ by circle invariance and subharmonicity. Divide by $-\log|s|^2$ and take limits. For a very ample bundle the order is $-\min_j(\nu_j-a\alpha_j)$ for eigenweights $\alpha_j$ and initial coefficient orders $\nu_j\ge0$. Near zero only $\nu_j=0$ can contribute. Subtract the initial slopes for $J+L$ and $J$ to get $b(a)=aw_L$ there. Convexity belongs to the actual metric on $L$, so $b(1)\ge b(a)/a\ge0$. No pole exists. The identity translate gives the lower bound.

## Limits

There is no uniform initial interval in $a$ required. Compactification and curve selection supply uniformity in $x$. Descent to a quotient additionally needs local slices, killing stabilizer characters in a power, and Kiselman's minimum principle (**CITED**). I did not verify the construction of the stable quotient. Do not transfer an auxiliary character perturbation to $L$.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** A complexified gauge orbit would need logarithmic convexity and weak weights for the actual action. Already $\mathrm{Re}\operatorname{tr}\operatorname{diag}(e^t,e^{-t})=2\cosh t$ has the wrong sign for convexity of the analytically continued plaquette cost $1-\cosh t$. This direct use fails.
