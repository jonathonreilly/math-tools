---
name: Joint uniformity from predictions through erasures
does: Bound the conditional entropy deficit of a whole block using single-site predictions made with independent erasures.
use_when: A few sites must look independent even after the rest of the observation is disclosed noisily.
kind: bound
field: Information theory
status: proved
checked: Codex checked both chain rules and the sharp parity example by hand. No replay of the source formalization.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000099-xor-backdoored-oracles-secure/xor-backdoored-oracles-secure.pdf §5, Definition 5.1 and Lemmas 5.2–5.3, pp. 9–10
found: 2026-12-22
---

## Statement

**PROVED** (§5, with the unerased probability kept explicit). Take $X$ uniform on a nonempty subset of a finite Boolean cube, restrict to coordinates $U$, and independently retain each bit with probability $p\in(0,1)$, displaying an erasure elsewhere. Write $Y$ for this marked observation. In bits put
$$
 d=|U|-H(X_U),\qquad b_i=1-H(X_i\mid Y_{U\setminus\{i\}}).
$$
Then $(1-p)\sum_{i\in U} b_i\le d$. For nonempty $S\subseteq U$ of size $k$, and $Q$ the product of the uniform law on $S$ with the actual law of $Y_{U\setminus S}$,
$$
 D_2(\mathcal L(X_S,Y_{U\setminus S})\|Q)
 \le p^{1-k}\sum_{i\in S} b_i .
$$
Here $D_2$ is KL with base-two logarithms. Total variation is at most the square root of this upper bound times $\sqrt{(\ln 2)/2}$ by **CITED** Pinsker. **CHECKED** the same statements hold for any law of the bits.

## Why it works

**CHECKED**. Remove $i$ after observing $Y_i$. For other indices the conditional $b_j$ retain their means by the tower rule. The expected drop in $d$ equals
$1-pH(X_i)-(1-p)H(X_i\mid X_{U-i})\ge(1-p)b_i$.
Induct. For the second bound expand the block deficit by the chain rule and allow each predictor to see all the other block bits. The mask already does that with probability $p^{k-1}$, independently of the bits and outside mask. The deficit in every remaining mask is nonnegative. This proves the price without restricting the outside information.

## Limits

**CHECKED**. For $k\ge2$ uniform bits subject to one even parity constraint on the block and independent fair bits elsewhere, $b_i=p^{k-1}$ inside the block, yet its deficit is one bit. The exponential dependence really can occur. In fact a fixed ordering improves the bound to $\sum_{j=1}^k p^{1-j}b_{i_j}$ by requiring only the preceding bits. The same proof works conditionally on a common auxiliary variable with independent masks.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for bounded blocks of binary flux labels. Apply conditionally on a remote row and test the *total* deficit of a fixed family of small blocks. Kill a growing-block argument with the parity example, or a uniform-reference argument by measuring a nonzero marginal bias even without the remote row. This controls KL, which alone cannot upper-bound a diagonal heat trace.
- Coding theory (2026-12-22) — **ARGUED**, useful for local uniformity in erasure decoding. A short parity check gives an explicit lower bound on one of the single-site predictions.
