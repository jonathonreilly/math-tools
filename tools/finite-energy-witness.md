---
name: Transporting a finite excitation by a half-time trace bound
does: Turn nonzero pressure loss and earlier heat control into an upper energy bound on an entire range of shapes.
use_when: A fixed crossing could be explained by many increasingly expensive excitations.
kind: comparison
field: Mathematical physics
status: proved
checked: Codex checked the half-time estimate, reciprocal secant and escaping chain example by hand.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 17–21, Theorem 2 and equations (5)–(6))
found: 2026-12-26
---

## Statement

PROVED component of Theorem 2. Let \(Z>0\) be symmetric in four integer periods at least two, a positive power sum in each at all periods with the same nonnegative spectrum when the other three are fixed. Let \(s\ge4\) be even, \(B\ge2\). Put \(W_Y(t)=\sum_i(\lambda_i(Y)/\lambda_0(Y))^t\) with multiplicities and \(E(Y)=\log(\lambda_0/\lambda_1)\), infinite for rank one. Assume \(\log W_Y(s/2)\le K\) on \([s,Bs]^3\) and
\(d=16\log Z(s,s,s,s)-\log Z(2s,2s,2s,2s)>0\).
For \(Y\in[2s,Bs]^3\),
\[
 sE(Y)\le H_3,\quad H_0=2K+2\log(30/d),\qquad H_{i+1}=2BH_i+2K+2\log16 .
\]

## Why it works

CHECKED. The four directional costs \(D(t;Y)=2\log W_Y(t)-\log W_Y(2t)\) in a doubling enter with weights \(8,4,2,1\). Some initial triple in \(\{s,2s\}^3\) has \(D(s;Y)\ge d/15\). Factoring out \(e^{-sE/2}\) from the excited contribution gives \(D(s;Y)\le2e^{K-sE/2}\). For fixed spectator pair \(Z'\), replace \(v=s\) or \(2s\) by \(u\in[2s,Bs]\). The pressure per site \(p\) decreases in each side and is convex in its reciprocal by the perspective of log-sum-exp. Therefore
\[
 p(u,v,Z')-p(2u,v,Z')\le p(s,u,Z')-p(2u,u,Z')
 \le(2-s/u)[p(s,u,Z')-p(2s,u,Z')].
\]
Multiplying by volume gives \(D(u;v,Z')\le4D(s;u,Z')\). The former is at least \(\log(1+e^{-uE(v,Z')})\ge e^{-uE(v,Z')}/2\). Iterate three times.

PROVED. If all subsequent dyadic cubic losses are bounded by \(d\), and the half-side cubic loss is at most \(M\), then \(K=B^3(M+d/15)/2\) suffices. Sum the pressure drops to the bulk infimum and bound \(\log W_Y(s/2)\) by the resulting excess times volume.

## Limits

CHECKED counterexample. At each site put one independent two-state variable per axis with transition eigenvalues \(1,r\) along its own axis. Then \(Z=\prod_i(1+r^{n_i})^{\prod_{j\ne i}n_j}\). The cubic loss is \(32s^3\log((1+y)^2/(1+y^2))\) with \(y=r^s\). Holding it fixed positive forces \(y\sim d/(64s^3)\), so \(sE=-\log y\to\infty\) while \(s^3\log(1+\sqrt y)\) diverges. Degeneracies are allowed by the upper bound.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. At a positive Wilson crossing, test half-side heat control at the very same coupling before interpreting the crossing as evidence of finite energy. The chain example kills that interpretation without additional input. Even a pass does not identify a local field or give a lower gap. Open on the physical trajectory.
