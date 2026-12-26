---
name: Separating random interiors under a change of measure
does: Transfer a search tail to a global tilt and factor local corrections inside successful stopping boundaries.
use_when: A product tilt is local only after random screens have been found.
kind: local-to-global
field: Random clusters
status: conditional
checked: Second moment transfer, conditioning order and telescoping by hand (Codex)
source: https://hexagonmath.org/2612.08043v1 §4.2–4.4, especially Proposition 4.4, pp. 13–16
found: 2026-12-26
---

## Statement

PROVED pattern, CHECKED bound. Let $Q$ be an auxiliary probability and $P=RQ/\mathbb E_QR$ with $K^{-X}\le R\le K^X$, $K\ge1$, $X\ge0$ and $\mathbb E_Q K^{2X}\le M<\infty$. Suppose a screen search fails on $G_L^c$ of $Q$-probability at most $A e^{-cL}$, $c>0$. On $G_L$, measurable from revealed data, suppose $Y=\prod_{i=1}^k Y_i$, the integrable factors are conditionally independent under $P$ given those data and their conditional means differ from fixed $z_i$ by at most $\epsilon_L$. Assume both the means there and $z_i$ have modulus at most $B\ge1$, and $\|Y\|_{L^2(P)}\le D$. Then with $b=\min(1,M\sqrt A e^{-cL/2})$,
\[
 |\mathbb E_PY-\prod z_i|\le k B^{k-1}\epsilon_L+D\sqrt b+B^k b .
\]

## Why it works

CHECKED. $\mathbb E_QR\ge1/\mathbb E_Q K^X\ge M^{-1/2}$. Cauchy–Schwarz transfers the failure probability to at most $b$. On success telescope the conditional means. On failure bound the actual correction in $L^2$ and pay for the missing constant.

PROVED application conditional on CITED inputs. Search inward for wired circuits in disjoint patches. Compare the true truncated tilt with the product of patch tilts by counting exterior loops. Reveal the circuits and exterior before conditioning. Inside, each tilt involves only the central mark, so use one-point estimates. Fix the search budget first, make the truncation radius small compared with the successful inradius, then increase the budget.

## Limits

A screen found by inspecting its interior can bias that law. The waiting-time and one-point locality inputs were not rechecked. The lemma does not construct screens.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. An exterior factor with bounded exponential moments could allow a rare-screen argument on two tori. First test whether conditioned interiors actually decouple without an order-area crossing cost. Untested.
