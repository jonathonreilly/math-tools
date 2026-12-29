---
name: Two delays for contracting a shell recursion
does: Retain the target decay exponent while absorbing late defects and a large finite net.
use_when: Bad continuations decay faster but a second bad event can only be detected after the first waiting period.
kind: multiscale
field: Planar random-cluster models
status: proved
checked: CHECKED parameter order and the geometric tail after renormalization (assistant)
source: https://hexagonmath.org/pdf/2612.07429v1 §§4.1–4.5, Propositions 12–13, especially pp. 18–19
found: 2026-12-26
---

## Statement

PROVED as the closing recursion. Let $0\le K_n\le1$ and $\mu,\Delta>0$. Set $H_n=2^{n\mu}K_n$, $M_n=\max_{i<n}H_i$. Suppose for all sufficiently large successive integer delays $r<r'$, then sufficiently small $d,\nu>0$, uniformly for $n>r'$,
$$H_n\le A(r,d,\nu)+M_n\left[C2^{-r\Delta}+C2^{r\mu-(r'-r)\Delta}+2^{r'\mu}\omega(d)+2^\mu\epsilon(2\nu)\right].$$
Here $A$ is finite, $C$ independent of the choices, $\omega,\epsilon\to0$ at zero. Then $K_n\le(2^{r'\mu}+2A)2^{-n\mu}$ for parameters chosen so each bracket term is at most $1/8$.

## Why it works

CHECKED. Each bad prefix of length $i$ costing $2^{-i(\mu+\Delta)}$ leaves a continuation of length $n-i-1$. Its normalized sum starting at $r$ is at most $2^\mu M_n2^{-r\Delta}/(1-2^{-\Delta})$. Losing the first $r$ steps on a second test gives the factor $2^{r\mu}$ and starts its tail at $r'-r$. Fix delays in order, then choose the net and separation. The net cardinality multiplies only $A$. Induction closes.

PROVED in the source by tracking $2X+(\kappa-4)F$ for $4<\kappa\le6$, where $X$ counts crossing strands and $F$ counts gaps with an unobstructed crossing. An extra strand pays at least as much as a lost gap. Higher charge supplies the strict exponent margin.

## Limits

A finite net whose size multiplies the recursive term can break the choice order. With zero margin the geometric cost diverges. The proof of the probabilistic inputs, including the disputed convergence in §1.3, was not audited.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open. Try charging a bad collar to the first scale with an extra independent crossing and move a net over boundary data into the terminal term. Kill it if the extra sector can be an abelian winding with no strict exponent gain, or if the net size diverges as the mesh shrinks. Neither estimate is known.
