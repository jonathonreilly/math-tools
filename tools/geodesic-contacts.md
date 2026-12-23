---
name: Contact-weighted enumeration of shortest paths
does: Pay for near returns by charging the alternatives removed or discounted at each step.
use_when: A naive path count loses the cost of contacts that also allow shortcuts.
kind: counting
field: Potts percolation
status: proved
checked: CHECKED by Codex — checked the single-path normalizer accounting including the terminal losses.
source: https://hexagonmath.org/2612.05719v1 — §4, Contacts and An adaptive count of paths
found: 2026-12-22
---

## Statement

PROVED (single-leaf specialization). On $\mathbb Z^d$, $M=2d$, fix the starting point of a self-avoiding path of $m\ge1$ steps. Set $H$ equal to the number of nonconsecutive adjacent path pairs and $k_w$ to the number of path neighbors of each outside vertex. Given a prefix through $v_j$, propose a fresh neighbor $w$ proportionally to $e^{-\lambda h_j(w)}$, $\lambda\ge0$, where $h_j(w)$ counts its neighbors strictly before $v_j$. Stop on a dead end. With $Z_j$ the normalizers and $S=\sum_{w\ {\rm outside}}\sum_{h<k_w,h\ge0}(1-e^{-\lambda h})$,
$$P(\gamma)=e^{-\lambda H}/\prod Z_j,\qquad
\prod Z_j\le M(M-1)^{m-1}\exp(-(H-M)/(M-1)-S/M+1).$$
Thus for nonnegative path costs $c$, $\sum_\gamma c(\gamma)\le\sup_\gamma c(\gamma)e^{\lambda H}\prod Z_j$.

## Why it works

CHECKED. Count each chord once on arrival and one unavailable neighbor on departure, except at the terminal vertex. Each exterior site sees successive exponents $0,\dots,k_w-1$, missing at most the terminal contact. At most $M$ losses of each kind occur. Use $\log(1-z)\le-z$.

If the path is an open geodesic, three edges from one exterior site to it would shorten the path. Two must hit indices two apart by bipartiteness. Hence with odds $t$ the allowed subset polynomial there is at most $1+k_wt+c_wt^2$, with $c_w$ the number of such index pairs. This pays an additional contact cost.

## Limits

The proposal can lose mass. The shortcut factor requires minimality in the open graph. The multileaf entropy and numerical rate were not checked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use for a Wilson surface without a shortest representative whose reweighting is controlled. A possible application is sharpening high-dimensional percolation path counts.
