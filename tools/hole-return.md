---
name: Hamming return bound uniform over exceptional subsets
does: Turn local compressed moment estimates into a bound for every subset of a random exceptional set after exposure.
use_when: One must control all subsets chosen after seeing a field, including correlated rare holes.
kind: concentration
field: Arithmetic probability
status: proved
checked: Codex · checked the duality, block covering and orientation cancellation
source: https://hexagonmath.org/2612.09406v1 pp. 15 and 23, geometry of missing words
found: 2026-12-29
---

## Statement

PROVED · Deterministic part of the last corollary. Use uniform measure on the sign cube of dimension $h\ge16$. Partition coordinates into $b$ nonempty blocks. On every block subcube obtained by freezing the exterior let $V$ project onto Walsh degrees $i$ with $|1-2i/d|\ge1/2$ for block size $d$. For a set $E$ suppose $\|V1_E V\|\le\delta$ on every subcube, where $1_E$ acts by multiplication. For every nonempty $S\subseteq E$, start uniformly in $S$ and flip a uniform set of $r$ coordinates, $1\le r<h$. The probability of returning to $S$ is at most
$$b\delta+(31/32)^{\min(r,h-r,\lfloor h/16\rfloor)}.$$
A sufficient local input is $\|V |Z|^{2p} V\|\le M$ with $|Z|\ge R>0$ on $E$, giving $\delta=M/R^{2p}$ for positive integer $p$.

## Why it works

CHECKED · By taking adjoints, every supported vector loses at most a fraction $\delta$ of its squared norm to each block's extreme degrees. Sum over exteriors. Every global extreme degree belongs to at least one block extreme by weighted averaging. On the rest, the flip eigenvalue is the average product in sampling without replacement from a population with both signs present at least $h/4$ times. Complement the sample if necessary. Pair the indicated number of sampled positions with unsampled ones. Randomly orient each pair. Any mixed pair cancels. At each exposure at least $h/8$ of each sign remain, so the conditional chance of mixing is at least $1/32$. Apply to $1_S$.

## Limits

The displayed constant for bounded $r$ does not tend to zero. For that conclusion require the input at every fixed narrower threshold $\omega>0$ with vanishing leakage, then couple bounded samples to replacement for a bound $\omega^{\min(r,h-r)}+O(\min(r,h-r)^2/h)$. I did not audit the sieve and growing moments establishing the probabilistic input. The paper leaves a signed comparison at the original clock open.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Untested. For candidate bad center-sign configurations try a block with frozen exterior. If a pinned exterior fills the block with bad configurations, the projection norm is one and this uniform version fails. An exact fixed-weight flip kernel is also required.
