---
name: A latent variable tree for sums of mixed derivatives
does: Choose a compact probability density whose signed sum of path derivatives has only polynomial variation in the dyadic depth.
use_when: Exponentially many differential terms share nested coordinate blocks and the input density is free to choose.
kind: construction
field: Probability
status: proved
checked: CHECKED by Codex · checked the local truncation, sign of the integration by parts and node-count loss
source: https://hexagonmath.org/2612.09609v1 · §3, local density and sum of many derivatives lemmas
found: 2026-12-29
---

## Statement

PROVED. Fix integer \(k\ge1\) and dyadic levels \(l_j\ge0\), \(N=\max l_j\). Give each slot \(j\) one variable \(x_{j,J}\) per level-\(l_j\) cell. For arbitrary signs \(\epsilon_I\) on level \(N\) cells, write \(J_j(I)\) for the ancestor at level \(l_j\). Some smooth probability density \(g\) compactly supported in the open unit cube \(|x_{j,J}|<1\) satisfies
\[
 \left\|\sum_I\epsilon_I\prod_{j=1}^k\partial_{x_{j,J_j(I)}}g\right\|_1\le C_k(N+2)^{C_k}.
\]

## Why it works

At each occupied node use its raw variables and, unless a leaf, one extra scalar. For their mixed derivative \(D\), parent scalar \(|t|\le1\) and leaf sign \(s\) (otherwise \(+1\)), take a smooth cutoff equal to one on the half cube times
\(\sum_{j=0}^L(s\lambda t)^j D^j e^{-L|x|^2}/j!\), then normalize, with \(\lambda=(10L)^{-(k+1)}/8\).
CHECKED. Gaussian derivative ratios through order \(L+1\) are bounded by \((10L)^j\) in one dimension by the Hermite recursion. The perturbation costs at most \(e^{1/8}-1\) relatively. In \(\partial_t-s\lambda D\) the series telescopes and cutoff errors are exponentially small.

Given the parent, use independent child densities. Child derivatives sum to one derivative of the product in the common scalar. Integrate by parts into the parent, paying a minus sign and one inverse \(\lambda\) per level. At the artificial root charge just the derivative of one fixed smooth density. There are at most \(k\) occupied levels and \(k2^N\) nodes, so \(L=\lceil C(k)(N+2)\rceil\) absorbs the exponential error.

## Limits

The constructed density depends on the signs and levels. Constants are not uniform in \(k\). I did not check assembly into measures on the infinite path space.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No immediate application to the prescribed Wilson density. Useful for constructing indistinguishable probes, with a free prior essential.
