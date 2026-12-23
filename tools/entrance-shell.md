---
name: Averaging disjoint closures over entrance shells
does: Turn likely access to a region into many candidate landings despite sparse long jumps.
use_when: A random exploration could hit a fresh box through a thin or distant set of edges.
kind: local-to-global
field: Long-range percolation
status: proved
checked: CHECKED by Codex — checked disjointness without assuming independent layers and the two landing losses.
source: https://hexagonmath.org/2612.05732v1 — §§3–4, choice of scales and extension lemma, steps 1–4
found: 2026-12-22
---

## Statement

PROVED (shell step). In a finite independent bond graph on lattice sites let $p_{xz}=1-e^{-\lambda_{xz}}$ with finite nonnegative intensities. Around a box $B$ write $B_j$ for its closed sup-distance $j$ enlargement, $o$ outside the largest enlargement used. Choose $N$ nonnegative integer radii $j$ spaced by at least $w\ge1$, including room for the next shell. In the induced exterior of $B_j$ reveal the cluster $C_j$ of $o$. Put $W_j=\sum_{x\in C_j,z\in B_j}\lambda_{xz}$. If $p_*$ bounds the probability of any open jump of length $>w$ meeting the largest enlargement, for any $L>0$ there is a deterministic chosen $j$ with
$$P(o\leftrightarrow B,\ W_j<L)\le e^L/N+p_*.$$

## Why it works

Call a radius weak if $W_j<L$ and $C_j$ meets $B_{j+w}\setminus B_j$. Given the exterior, closing every entrance costs probability $e^{-W_j}$. CHECKED. Weak-and-closed events are disjoint. At the larger such radius the full cluster stays outside, so cannot meet the smaller shell. Average over radii. Otherwise first entrance jumps farther than $w$.

For $W_j\ge L$, if weights per landing are at most $A>0$, take a heaviest class modulo $4m+3$ in each coordinate. The sum $\mu$ of entrance probabilities there is at least $(1-e^{-A})L/[A(4m+3)^d]$. Require disjoint internal open seed boxes of probability $\rho$ as well. Conditional on the exterior, fewer than $\rho\mu/2$ successful landings costs at most $4/(\rho\mu)$. If a seed and poor onward quality have joint probability at most $\rho\gamma/\tau$, Markov charges at most $2\gamma/\tau$ for that many poor landings. Quality must be determined by the internal bits. Use the CITED gluing comparison after fixing those bits.

## Limits

The large number of layers is real. The paper chooses $r=O(w)$ after fixing the other constants and uses $\liminf w^d\sum_{\|x\|_\infty>w}J(x)=0$ to suppress skips. I did not audit the adaptive contour count. Criticality at the borderline power tail is a natural test where this hypothesis fails.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested. For a polymer representation test the conditional probability of closing all routes into a shell. A cost exponential in the lattice area forces more layers than a fixed physical box permits.
