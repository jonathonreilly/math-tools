---
name: Recovering a real by a confined binary walk
does: Turn pointwise computability of addition through a Borel map into recovery of a parameter from four fixed values.
use_when: The reduction program varies with its inputs but can be made locally constant on a countable family of shifts.
kind: logic
field: Computability theory
status: proved
checked: CHECKED by Codex for the category pullbacks, two-program invariant and effective frequency bound. Lean checks walkFrequency for the telescoping identity. The all-input representation theorem was not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-the-Turing-degrees-September-24-2026/paper.pdf §4, four-value recovery and §5, rigidity (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-the-Turing-degrees-September-24-2026/build/sections/recovery.tex#L1-L215)
found: 2026-12-28
---

## Statement

PROVED. Let $F:\mathbb R\to 2^{\mathbb N}$ be Borel with countable fibers and $F(x+y)\le_T F(x)\oplus F(y)$ for every pair. Here $\oplus$ interleaves oracles and $\le_T$ denotes Turing reducibility. For every irrational $0<t<1$, comeagerly many $(u,v)\in\mathbb R^2$ admit a rational $0<\delta<1$ such that the strict rational lower cut of $t$ is computable from
$$ F(u)\oplus F(u-v)\oplus F(v-u+\delta t)\oplus F(v-u+\delta(t-1)). $$

## Why it works

CHECKED. The least successful program index $e(x,y)$ is Borel by testing all output bits. Restrict $e$ and $F$ to respective comeager sets of relative continuity. For $H=\mathbb Q+\mathbb Qt$, simultaneously put $u+s$ and both argument pairs $(u+s,v-u+a),(v+s,u-v)$ in their good sets for every $s,a\in H$. These are pullbacks under open projections or invertible affine maps. Within a radius $\rho<1$ of zero the two indices are fixed. A step from $u+s$ adds $v-u+a$, then $u-v$. The return program needs $|s+a|<\rho$ too.

Pick good offsets $-\rho<b_-<0<b_+<\rho$ distinguished by one output bit, possible by countable fibers. Choose rational $\delta$ small enough that the bit stays constant on the two inward strips of width $\delta$ in the good set and $3\delta<b_+-b_-$. Start at $s_0=0$. Let $r_n$ indicate agreement with the right bit and take $s_{n+1}=s_n+\delta(t-r_n)$. Near either end it moves inward and elsewhere cannot escape. It stays in $H$. By program substitution the four oracles compute every $r_n$ without knowing the offsets. Thus
$$\left|t-\frac1N\sum_{n<N} r_n\right|<1/(N\delta).$$
The intervals eventually decide every rational query.

## Limits

The indices, bit and rational step may depend nonuniformly on the pair. The recurrence needs actual total reductions on its trajectory. CITED in the application is Slaman–Woodin’s representation of an arbitrary degree automorphism on **all** inputs. The comeager cone-avoidance argument fixes the target before varying the auxiliary pair.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. Confinement estimates a scalar frequency, with no control of transfer multiplicities.
- Martin’s conjecture on degree-invariant functions (2026-12-28) · ARGUED · untested for subclasses. Check the addition inequality and countable fibers before trying to turn the generic bound into a cone statement. Category alone does not give that upgrade.
