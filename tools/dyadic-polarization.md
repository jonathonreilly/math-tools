---
name: Dyadic martingale polarization
does: Gives exponential decay of the minority probability while keeping only linearly many probability levels for a fixed step fraction.
use_when: A fair update should nearly decide a binary choice without losing the mean or requiring an exponential state space.
kind: concentration
field: Probability and algebraic complexity
status: proved
checked: CHECKED by Codex via a variance identity and grid induction. Lean checked the root inequality in LocalChecks.rootStep.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000031-pke-from-near-linear-goldreich/tex/proof/walk.tex#L3-L31 (The walk), building on https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000029-pke-from-noisy-3xor/tex/coins.tex#L11-L23 (unrounded step).
found: 2026-12-22
---

## Statement

**PROVED** in note 31. Take integers $j,q\ge1$, $b=2^{-j}$ and $h=32q/b^2$. Start $P_0=1/2$. Write $m(p)=\min(p,1-p)$ and let $d(p)$ be the largest power of two at most $m(p)$. Given the past, choose either sign with equal probability and set
\[
 P_{t+1}=P_t\pm b\,d(P_t).
\]
All states are strictly between zero and one. The probability that the majority prediction $\mathbf1_{P_h>1/2}$ is wrong on a conditionally Bernoulli$(P_h)$ bit is
\[
 \mathbb E m(P_h)\le 2^{-q}.
\]
Across all times through $h$ at most $2(h+1)/b$ different values of $P$ occur. Thus one can propagate the distribution exactly by adding the two outgoing half-masses per state. **PROVED** in note 29 for the unrounded step of size $m/2$ is the related bound $\mathbb E m(P_t)\le0.97^t$, without the same state count.

## Why it works

**CHECKED.** The sign symmetry preserves the mean. Write $\eta=bd/m\in(b/2,b]$. Relative to the current nearer endpoint the two new distances are $m(1\pm\eta)$, and changing the nearer endpoint only reduces them. The two roots $u,v=\sqrt{1\pm\eta}$ satisfy $(u^2+v^2)/2=1$ and $|u-v|=2\eta/(u+v)\ge\eta$. Their mean is therefore at most $\sqrt{1-\eta^2/4}\le1-\eta^2/8$. Consequently
\[
 \mathbb E\sqrt{m(P_t)}\le 2^{-1/2}(1-b^2/32)^t.
\]
Use $m\le\sqrt m$ and $e^{-q}\le2^{-q}$. With $\eta=1/2$ the exact root average is $(\sqrt{3/2}+\sqrt{1/2})/2<0.97$.

**CHECKED.** Distance falls by at most a factor two per step, giving at most $h+1$ dyadic scales. At scale $d$, $P$ and $m$ are multiples of $bd$ initially and after any step to a finer or equal scale. A step to a coarser scale must land exactly at distance $2d$, since $m<2d$ is on the old grid and moves at most one grid unit. This proves the invariant. The half-open interval $[d,2d)$ contains $1/b$ grid points and each distance gives at most two probabilities.

## Limits

**CHECKED.** Fairness alone permits the constant martingale. If the step fractions shrink, the proof pays their squared sizes in the exponent. The finite state count uses both a dyadic fraction and a grid-aligned start. The original computational model and subsequent applications were not checked.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed as a direct route.** Revealing links gives a martingale for the posterior probability of a phase. The bound would polarize that posterior. A mixture of two perfectly distinguishable phases already has zero posterior uncertainty after one revealing observation while keeping two sectors. This is the wrong conclusion for single-sector dominance. No estimate separates SU(2) from U(1).
- **Polarization of binary channels (2026-12-22) · ARGUED, untested.** A finite-state comparison process for a channel recursion would require a lower bound on relative motion on both branches, including near an endpoint.
