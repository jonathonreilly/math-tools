---
name: Reverse probes protected by a differing bit
does: Estimate a string of availability tests near a prescribed path by coupling backwards to independent samples.
use_when: Reverse trajectories carry distinguishing bits until their switch addresses become fully random.
kind: comparison
field: Probability on switching networks
status: proved
checked: Checked the last protected reverse step and a union bound on unrestricted ideal addresses (Codex, by hand)
source: OpenAI 238 [§17, reverse probes, lemma on prescribed base paths](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-information-under-deterministic-coordinate-sweeps-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. Use words of $d\ge1$ bits, $n=2^d$. Each step drops the first bit and appends that bit XOR an independent fair coin indexed by the step and the remaining suffix. Fix the history through time $a$ and a set $A_a$ of size $h$, and transport it by these permutations. Take $0\le a\le u-d$, $0\le v\le\lfloor d/2\rfloor$, $u+v\le5d$, all integral. Prescribe one feasible trajectory $W$ from $a$ through $u+v$. Optionally prescribe a jointly feasible second through $u$, agreeing with the first in bit indices $u-d+1,\ldots,u-d+v$ when a word at time $s$ has indices $s-d+1,\ldots,s$. Condition on nothing further in the future.

Flip the first bit of $W_s$ to form $Z_s$. Then
$$
 \left|E\left[2^{-\sum_{s=u}^{u+v-1}1_{\{Z_s\in A_s\}}}\,\middle|\,\text{prescriptions}\right]
 -(1-h/(2n))^v\right|\le100d^3/n .
$$

## Why it works

CHECKED. Trace the queries back to $a$, exposing in decreasing time. Ideal probes prepend independent bits at every reverse step. Couple to the physical switches until a shared or prescribed address is requested. At a reverse step $k\to k-1$ the address is the first $d-1$ bits. The flipped index $\ell=s-d+1$ prevents conflict through $k=\ell+1$ inclusive. For two active probes use the later start, whose flipped bit was unchanged in the earlier word. After protection expires the ideal address is uniform on $2^{d-1}$ possibilities. Sum over at most $5d(2v+\binom v2)$ comparisons in the unrestricted ideal experiment. Each ideal endpoint ran at least $d$ steps, so membership is independent Bernoulli with mean $h/n$. A bounded test loses at most the conflict probability.

## Limits

ARGUED. The estimate is absolute. It can swamp a tiny survival probability. Additional conditioned paths need their own address separation. I checked the probe lemma, not the later collision minorization.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, no direct use. Reversing several Wilson paths still reuses plaquettes. A paired loop and its reverse can share every local variable, so a small conflict probability would require a separate randomization.
