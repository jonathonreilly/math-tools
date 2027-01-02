---
name: Instability from two compressible traces with an error floor
does: Force nearly identical measurements of separated parameters by quantizing only a compressed middle bilinear form.
use_when: A nonlinear measurement has parameter-independent outer factors and nonuniform small-scale leakage.
kind: counterexample
field: Inverse problems
status: proved
checked: Codex checked the quantization error, rank balance and perturbation prefactor.
source: https://arxiv.org/pdf/2612.36137v1 pp. 14–16, Proposition 3.1 and Theorem 3.3
found: 2026-12-28
---

## Statement

PROVED in the paper's measurement spaces. CHECKED abstract form. Suppose a ball of radius $\delta$ about zero contains a finite $c_0\delta$-separated packing with log cardinality at least $c_1\delta^{-b}$ for every sufficiently small $\delta$, $b,c_0,c_1>0$. Scalar measurements on two Banach unit balls have differences from background $M_p(g,h)=B_p(Pg,Qh)$. The bilinear forms satisfy $B_0=0$ and $\|B_p-B_{p'}\|\le L\,\mathrm{dist}(p,p')$. Fixed bounded maps satisfy
$$a_N(P)+a_N(Q)\le C(e^{-cN^\beta}+\eta),\quad N\ge1,\quad c,\beta>0,\quad 0\le\eta\le1,$$
where $a_N$ is the operator norm distance to rank $<N$. Then two distinct packing points have
$$\|M_p-M_{p'}\|\le C' LC^2\delta(e^{-c'\delta^{-b\beta/(2+\beta)}}+\eta).$$
Constants depend on the packing and exponent constants, independent of $\eta,\delta,L,C$.

## Why it works

CHECKED · Approximate both factors to within twice the stated error budget. Their norms are $O(C)$ from $N=1$. Truncation costs $O(LC^2\delta(e^{-cN^\beta}+\eta))$. CITED · Auerbach bases on the two finite ranges have unit vectors and unit coordinate functionals. Round each of fewer than $N^2$ middle entries of size at most $L\delta$ to mesh $L\delta e^{-cN^\beta}/N^2$, splitting complex parts. This costs $O(LC^2\delta e^{-cN^\beta})$ and needs $O(N^{2+\beta})$ log cells. Choose $N$ a small constant times $\delta^{-b/(2+\beta)}$ rounded down and use pigeonhole.

## Limits

With only boundedness of the forms one loses the factor $\delta$. Parameter-dependent outer factors require an additional net. The paper obtains the fixed factors by a resolvent identity, retaining the perturbed resolvent in the middle. I did not verify each PDE packing or the time-dependent refinements.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct gap bound. As a falsifier for reconstruction from a few probes, a family of separated perturbations must also separate the target trace. Indistinguishability of observations alone does not establish that.
