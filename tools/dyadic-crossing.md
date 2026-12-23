---
name: Finite crossing cost for dyadic network sums
does: Lower bound the length of a short list of networks reproducing two crossing equality tensors with controlled digit errors.
use_when: Each binary digit is integral after correction and errors are small before weighting the digits.
kind: bound
field: Tensor networks and communication complexity
status: proved
checked: Codex by hand, checked the many-copy error estimate only
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000146-inner-product-depth-two-threshold/tex/networks.tex#L40-L65 (Main technical theorem. See grids.tex lines 23–41)
found: 2026-12-22
---

## Statement

PROVED in the note. Put $a,b,c,d$ in the plane with $ac,bd$ nonparallel and crossing in their interiors. Let $X$ enforce equality of $n_1,n_2$ bits respectively along these segments, with $n_i\ge0$ integers. Set $L_0=n_1|ac|+n_2|bd|$, and let $L_1$ be the length of any segment tree connecting the four points. Each of $D\ge1$ integer-entry networks with these external bits has length at most $L_0-\lambda$, counting inner wires by number of bits times Euclidean length. Wires may cross. Nodes multiply their entries and internal indices are summed.

Suppose $X=\sum_{j=0}^{s-1}2^j(Y_j+E_j)$, $s\ge1$, each parenthesis integral entrywise, each $Y_j$ in the dyadic span of the list. Use operator norm from $ab$ to $cd$. If $\sum_j\|Y_j\|\le\Gamma$, $\sum_j\|E_j\|\le\delta$, $\Gamma\ge1$, $0<\delta<1$, and rational $0<\theta<1$ satisfies $4\Gamma^\theta\delta^{1-\theta}\le1$, then
$$\theta(\lambda-L_1\lceil\log_2D\rceil)<L_1+1.$$

## Why it works

CHECKED. Replace $2$ by a variable $z$. In an integer multilinear contraction of $r$ copies bounded by the product of norms over complex arguments, terms using fewer than $\theta r$ good factors have each coefficient bounded by $2^r(\Gamma^\theta\delta^{1-\theta})^r\le2^{-r}$ by Cauchy on the unit circle. After scaling by $2^{-q}$ for integer $q>0$, first discard degrees $\ge q$ modulo one by integrality of the full polynomial. Smaller weights sum to less than one. Thus many copies must use the short networks. PROVED route in the note — metric duality, rerouting and compression would then allow a machine to approximate its own value shifted by half modulo one.

## Limits

I did not verify that long diagonalization. The library’s half-perimeter estimate uses an asymptotic relative Euclidean error model. This finite statement needs a different digit decomposition and a specific flattening.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. A cutoff-dependent truncation of a transfer kernel gives neither integral digits with this norm budget nor two exact equality wires.
- Matrix rigidity (2026-12-22) — ARGUED, open for stronger parameters. Test whether the low-rank plus sparse decomposition gives a length saving larger than the tree cost of distributing the summand index.
