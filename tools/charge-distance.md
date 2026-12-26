---
name: Charge distance at a moving spectral crossing
does: Bound the first possible mixing order and find the leading minimum gap after allowing the crossing to move.
use_when: Two symmetry sectors cross transversely and the perturbation has known charge transfers.
kind: decay-and-gaps
field: Analytic perturbation theory
status: proved
checked: CHECKED by scan author by rederiving the grading and the minimum shift, with a cancellation example.
source: https://arxiv.org/pdf/2612.40495v1 Supplement Theorem 1, (S1)–(S25), pp. 7–9
found: 2026-12-26
---

## Statement

PROVED. On a finite-dimensional bipartite system evolve a fixed pure joint charge eigenstate by $H_s+\epsilon V$, both terms Hermitian. Commuting additive charges $Q_A+Q_B$ commute with $H_s$ and charge differences are integer vectors. At $(t_0,0)$ suppose two reduced density eigenvalues of distinct local charges $q,q'$ meet at a positive value, are simple in their respective blocks, isolated as a pair and have unequal time slopes. Let $D$ be the nonzero charge transfers of $V$, $n$ the shortest sum length in $D$ for $q'-q$ (infinite if impossible). In a sufficiently small fixed time interval around $t_0$, the minimum splitting is $O(|\epsilon|^n)$ for finite $n$ and zero for infinite $n$. If the exact effective off-diagonal entry on the zero-detuning curve first has term $\kappa_r\epsilon^r\ne0$, the minimum is $2|\kappa_r||\epsilon|^r+o(|\epsilon|^r)$ with $r\ge n$.

## Why it works

PROVED. Each Dyson insertion adds at most one transfer. Partial trace forces equal discarded charges and $D=-D$. Orders add under operator products, so the resolvent series, doublet projector $P$ and direct rotation
\[
 [PP_0+(1-P)(1-P_0)] [1-(P-P_0)^2]^{-1/2}
\]
retain the grading. Here $P_0$ is the unperturbed pair projector at the same time. Compress the rotated matrix back to that pair. Its diagonal difference $h$ vanishes along an analytic $t_c(\epsilon)$ and its off-diagonal $b$ and $\partial_tb$ are both $O(|\epsilon|^n)$.

CHECKED. The squared gap $h^2+4|b|^2$ has second time derivative bounded below locally and first derivative $O(|\epsilon|^{r+n})$ on $t_c$. Thus the minimizing time differs by $O(|\epsilon|^{r+n})$. For $h=t-\epsilon,b=\epsilon t$ the fixed-time off-diagonal vanishes at $t=0$ but the moving crossing gives order two.

## Limits

The transfer length need not be attained. If the entry vanishes identically along the curve the crossing persists. No uniform statement as the outside spectrum approaches, and no audit of the numerical spectroscopy.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open as a perturbative diagnostic only. Grade a finite transfer truncation by electric center charge and a proposed seam perturbation by its sectors. Check isolation first, then multiplicity in the neutral block. A neutral perturbation cannot lift a protected intersector crossing this way. An entanglement splitting is not the Hamiltonian gap.
