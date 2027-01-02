---
name: Capped inverse-square-root allocation by one scalar equation
does: Approximate the best saturated sampling cost within a sharp factor of 27/23.
use_when: Splitting a budget over many targets permits abandoning some targets at a fixed loss.
kind: comparison
field: Statistical decision theory
status: proved
checked: CHECKED by Codex · rederived the cubic slack and checked the saturating two-row example
source: https://hexagonmath.org/2612.09595v1 · §2, finite budget allocation theorem
found: 2026-12-29
---

## Statement

PROVED. For probability vectors \(q,m\) on \(d\) rows, integer \(n\ge1\), and menu sizes \(k_i\ge1\), set \(A_i=k_i(1+\log k_i)\), \(\ell_i=(q_i^2 A_i)^{1/3}\). Let \(W(m)=\sum q_i\min(1,\sqrt{A_i/(nm_i)})\), charging the cap for \(m_i=0\). Solve
\[
 B=nt^3=\sum_i\min(q_i,t\ell_i),\quad t>0,\quad m_i^*=\min(q_i,t\ell_i)/B .
\]
The root is unique and
\[
 23B/27\le\min_m W(m)=\min_S\left(\sum_{i\notin S}q_i+(\sum_{i\in S}\ell_i)^{3/2}/\sqrt n\right)\le W(m^*)\le B.
\]

## Why it works

CHECKED. Divide the root equation by \(t\) for uniqueness. Hölder on uncapped rows gives the subset lower bound. Assign mass proportional to \(\ell_i\) there for the converse, using any allocation for zero total. Substitution gives the upper bound. For \(u=t\ell_i,\ y=q_i\sqrt{A_i/(nm_i)}\), use \(u^3=nm_it^3y^2\) and \(4u^3-27uy^2+27y^3=(2u-3y)^2(u+3y)\). Cap \(u,y\) at \(q_i\) and sum to lose only \(4B/27\).

## Limits

For \(n=9,\ k=(1,6),\ q=(8,5)/13\), \(t^3=1/13,\ W(m^*)=9/13\) while \(W(1,0)=23/39\). The objective is a design surrogate. The statistical lower bound needs additional menu-width conditions. Unequal menus need not have a prefix optimizer.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No use for a proof of the Wilson bound. An allocation of sampling effort cannot certify cutoff uniformity.
