---
name: Information charges on nested words
does: Adds lower bounds from repeated exclusion tests across different observation lengths using one entropy rate.
use_when: A finite alphabet updates persistent state variables and a forbidden event reveals information at many scales.
kind: multiscale
field: Information theory
status: proved
checked: Codex checked both finite inequalities by chain rule including the two translation costs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-Step-Walks-on-Gaussian-Primes-September-26-2026/paper.pdf §§7–8, information cost and common-law telescope
found: 2026-12-26
---

## Statement

**CHECKED** finite formulation of two **PROVED** steps. Let $W_L(t)$ be $L$ consecutive letters starting at $t$ in a random word on $K$ letters. For $L_1\mid\cdots\mid L_m$ positive, let $Q_j(t)=(X_1(t),\ldots,X_j(t))$ be finite, $Q_0$ empty. $Q_j(0)$ and the first $a$ letters must determine $Q_j(a)$ for each $L_j$-block start $a<L_{j+1}$, $j<m$. Suppose at these starts
\[
 H(W_{L_j}(a)\mid Q_j(a))\le H(W_{L_j}(0)\mid Q_j(0))+e_j .
\]
Then in nats
\[
 \sum_j L_j^{-1} I(X_j(0);W_{L_j}(0)\mid Q_{j-1}(0))
 \le\log K+\sum_{j<m} e_j/L_j .
\]

To lower bound a term, let $(O',X',W)$ denote its prefix, new state and word. Suppose $O',X'$ come from finite $O,X$ by bijections on each variable given a finite shift $S$ (the $X$ bijection may depend on $O$). Draw $n\ge1$ replicas of $(S,W)$ independently given $(O,X)$. If from the replicas and $O$ one can list each coordinate $X_i$ of the vector $X$ with certainty in a list of mean size $\le B_i$, then
\[
 I(X';W\mid O')\ge [H(X\mid O)-\sum_i\log B_i]/n-2H(S).
\]

## Why it works

Partition the next word into the shorter blocks. Conditioning each on its updated state gives an upper bound by the chain rule. Thus the next initial entropy rate is bounded by the preceding residual rate plus $e_j/L_j$. Subtract and telescope. For the second inequality bound remaining entropy by the log product of list sizes and use Jensen. Conditional independence caps information of all replicas by $n I(X;S,W\mid O)$. Removing $S$ once as signal and once as conditioning costs at most $H(S)$ each time.

In the paper a short self-avoiding word has disjoint opportunities to reject a candidate residue since $DL<\sqrt p$. Per-replica rejection probability $\ge cL/p$ leaves at most $p e^{-ncL/p}$ expected survivors beyond the exceptional set. The resulting rates of order $1/\log T$ have divergent sum over the scheduled batches.

## Limits

Separate time laws cannot be added. A common randomized origin handles shift error in the paper. Conditional replicas need not be actual disjoint samples. I did not rederive all schedule estimates.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Test a fixed finite readout of a stationary sequence of slabs and nested predicted flux labels. Before any information estimate, exhibit the deterministic update from the readout. Full boundary data have a growing alphabet. A conserved label repeated at every scale has zero new information after the first, so persistence alone fails this test.

