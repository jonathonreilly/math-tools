---
name: Resampling a random function through one common value
does: Force two functions to agree at a hidden random input and charge small agreement sets to the entropy of one answer.
use_when: An equality has a geometric interpretation and one needs to locate a pair of functions with substantial overlap.
kind: bound
field: Information theory
status: proved
checked: Codex derived a joint entropy identity and checked a constant-function obstruction by hand
source: Note 000080 [Lemma 9.4(b), p. 22](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000080-shortened-codes-become-random/shortened-codes-become-random.pdf)
found: 2026-12-22
---

## Statement

**PROVED** as an information bound for random linear maps. **CHECKED** for any random function $F$ between finite sets, independent of $X\sim\mu$. After seeing $(X,F(X))$ draw $F'$ independently from the corresponding posterior. Let $C(f,g)=\mu\{x:f(x)=g(x)\}$. In nats,
$$\mathbb E\log(1/C(F,F')) + I(F;F')\ \le\ H(F(X)\mid X).$$
Thus if with probability $\alpha$ the two functions agree on a set of mass at most $\delta\in(0,1)$, the answer entropy is at least $\alpha\log(1/\delta)$. The probability is under the *coupled* pair law.

## Why it works

Both maps have their original law even given $X$. Their shared value makes $I(F;F'\mid X)=H(F(X)\mid X)$ by conditional independence inside each fiber. By the chain rule this equals $I(F;F')+I(X;F,F')$. Given the pair, $X$ is supported on the agreement set, so the divergence of its posterior from $\mu$ costs at least $\log(1/C)$. The excess is exactly the divergence to $\mu$ conditioned on that set.

## Limits

Replacing the pair by independent prior draws is invalid. For a uniformly random constant binary function the resampled pair is identical and all the answer entropy goes to $I(F;F')$. The source also needs a separate rank estimate, which this inequality cannot supply. No audit of the full shortening theorem.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open as a diagnostic.** Take functions to be slice configurations evaluated by a random finite-valued gauge-invariant probe. Couple by a shared probe value. If pairs with distinct midpoint laws have small agreement sets, this bounds their frequency. Test the ratio of answer entropy to log inverse agreement first. For balanced independent binary answers and agreement near $1/2$ it gives only one. For the related shared-label experiment, the batch study in `axis-test.md` derives a necessary covariance inequality on the short box. If the signs are all odd under one center flip, test an even loop commutator against itself halfway around the box. A large covariance rules out the proposed equal error budgets. The Wilson inputs remain open.

- **[Fourier entropy–influence conjecture](https://arxiv.org/abs/2606.00246) (2026-12-22) — ARGUED, untested.** Let $F$ be a Walsh character with index drawn from the squared Fourier spectrum of a Boolean function. Two distinct characters agree on half the uniform cube. Try a sequence of biased probes so that log inverse agreement measures the size of the symmetric difference of the indices. The first obstruction is a uniform law on singleton indices. It has entropy $\log n$ and mean size one, so any successful argument must use a property of Boolean spectra beyond normalization.
