---
name: "Propagate separation of large clusters along a path"
does: "One-edge separation estimates control arbitrary endpoint separation with reciprocal opening costs."
use_when: "Only short generators admit two-cluster estimates and intermediate clusters may be tiny."
kind: comparison
field: "Long-range percolation"
status: proved
checked: "CHECKED by Codex. Provided a one-step proof sharpening the paper’s sum and extending it to a uniform conditional opening bound."
source: "https://hexagonmath.org/2612.07433v1 §5, points that differ in several digits, path lemma"
found: 2026-12-28
---

## Statement

**PROVED** in the paper for independent edges on a finite interval. Along a path \(y_0,\ldots,y_n\) with distinct edges open with probabilities at least \(p_*>0\), write \(D(i,j)\) for the event that the two vertices belong to different open components, both of size at least a fixed \(M>0\). The source bounds \(\Pr D(0,n)\) by \(\sum_{0\le i<k\le n}(2/p_*)^{k-i-1}\Pr D(k-1,k)\).

**CHECKED, stronger form derived here.** On any finite undirected graph with random open edges, let the conditional chance of opening edge \(y_{j-1}y_j\), given all other edges, be at least \(p_j>0\) almost surely. Then
\[
 \Pr D(0,n)\le\sum_{k=1}^n
 \frac{\Pr D(k-1,k)}{\prod_{j=1}^{k-1}p_j}.
\]
The empty product is one. A fixed walk is enough. The bound in the reverse direction also holds.

## Why it works

**PROVED.** The paper jumps from the last point of the initial cluster to the next large cluster, opening the intervening edges and counting possible original closed sets.

**CHECKED.** Instead consider \(D(0,n)\setminus D(0,1)\). Vertex \(y_1\) is outside the last cluster, since that cluster is large. Force the first edge open. This joins \(y_1\) to a large cluster without reaching the last one, so \(D(1,n)\) holds after the change. Given all other bits, the event that forcing the edge gives \(D(1,n)\) is deterministic. Its probability is at most \(\Pr D(1,n)/p_1\) because the actual edge is open with conditional probability at least \(p_1\). This gives the recurrence \(\Pr D(0,n)\le\Pr D(0,1)+p_1^{-1}\Pr D(1,n)\). Iterate.

**PROVED** in the application. For a fixed set of binary digits flip them in increasing order. Each intermediate translation of the start is injective, so summing the one-edge terms counts each unoriented edge at most twice at a fixed step. A **CITED** two-ghost estimate can then be used at the available lengths.

## Limits

**CHECKED.** The [one-step algebra](../work/Contacts.lean) was kernel-checked under the probability inequalities ([log](../work/contacts-final.log)). Marginals alone do not suffice for the forcing proof. For example, with two complementary bits neither has a positive conditional lower bound. The cost may still be exponential in path length. Adaptive path selection requires a fresh conditional estimate.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, untested.** This could shorten a comparison in a positive graphical representation. First test whether a local reconnection has conditional probability bounded below for every allowed exterior. A hard fusion rule or a probability tending to zero with the cutoff kills the application. No such uniform representation has been shown.
