---
name: Lipschitz list compression preserving a rank gate
does: Compress two-channel rows to fewer than n exceptions while preserving separated threshold outputs.
use_when: A hard top list is unstable at ties but the output vanishes when too many entries are large.
kind: construction
field: Streaming and space complexity
status: proved
checked: CHECKED by Codex for the exact stationary case and the dimension-free Lipschitz constant
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Derandomization-of-Logarithmic-Space-L-equals-RL-equals-BPL-September-23-2026/paper.pdf §8, update map and stationary reference
found: 2026-12-22
---

## Statement

PROVED · Special case of the row update. Take a finite row $w=(a_y,b_y)$ padded with arbitrarily many copies of $(z,0)$, $z\ge0$. Write $r_j$ for descending rank $j$, $m_y=\max(|a_y|,|b_y|)$, $n\ge K\ge1,\ \rho>0$. Set
$$
 u=\max(z,\rho,r_n(m)),\quad q=r_K(a),\quad z'=\max(u,\min(q,3u)).
$$
Replace $w_y$ by $(z',0)$ plus $w_y-(z',0)$ clipped separately in both coordinates to $\pm7(m_y-2u)_+$. This map including the default is 28-Lipschitz in sup norm and has fewer than $n$ exceptions.

If $a_y\ge-\eta,\ |b_y|\le\eta,\ \rho\le\eta$, it exactly preserves every $G(q)B(a_y,b_y)$ where $G$ is constant through $\eta$ and zero from $g>\eta$ onward, and $B=0$ for $a_y\le e$, $e>3g$. This persists under repeated such compressions without increments.

## Why it works

CHECKED · Sizes up to $2u$ reset, those at least $3u$ survive because $m+3u\le7(m-2u)$. Ranks are 1-Lipschitz. An input change $\delta$ moves the default by at most $3\delta$, the clipping radius by $21\delta$ and the displacement by $4\delta$.

If $q>\eta$, then $u\le q$. When $q\ge3u$ the top $K$ stay fixed. Otherwise $z'=q$ and clipping toward $q$ preserves the rank. If $q\le\eta$, the new rank stays at most $\eta$. An open gate therefore leaves all relevant entries unchanged, and the default cannot create a new one.

## Limits

CHECKED · The metric compares padded arrays, not list indices. With increments between rounds the worst Lipschitz price is $28^j$ after $j$ rounds. The paper groups slacks dyadically and charges overflows separately. I did not verify those integrated moment estimates.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use for a full trace. Take many individually tiny positive modes whose total is fixed. A gate can discard them all while changing the trace by order one.
