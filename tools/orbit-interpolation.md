---
name: Gamma normalization of moving-endpoint moments
does: Recover an infinite Taylor series of Kepler orbit integrals from a finite initial segment.
use_when: An angular integral has polynomial velocity weights and vanishing radial factor at both moving endpoints.
kind: algebraic
field: Post-Newtonian dynamics
status: proved
checked: CHECKED by Codex via coefficient differentiation and factor ratios
source: https://arxiv.org/pdf/2612.40536 eqs. (36), (41)–(45), App. A (A5)–(A10)
found: 2026-12-26
---

## Statement

PROVED. Take integer $D\ge0$, $n=D+4$, real $x$ near zero, $W=x+\sqrt{1+x^2}\cos t$, $a=\pi/2+\arctan x$. Let
$$F(x)=\int_{-a}^a W^4 P(1+2xW-W^2,W^2,xW)\,dt$$
for a homogeneous polynomial $P$ of degree $D$. Write $C_m=(m+1)[x^{m-4}]F$ for $m\ge4$. Then
$$ C_m=\frac{2^{m+1-n}\sqrt\pi\,\Gamma((m+3)/2)}
{\Gamma(m-3)\Gamma(n+1-m/2)}Q(m),\qquad \deg Q\le D.$$
Use reciprocal gamma at poles. Interpolate from $C_4,\ldots,C_n$ after dividing by the prefactor. Thus even orders beyond $2n$ vanish.

## Why it works

CHECKED. For $J_p=\int W^p dt$, integrate $(W^{p-1} W_t)'$ to replace $xJ_q$ by $((q+1)J_{q+1}-qJ_{q-1})/(2q+1)$. Only $J_{4+2s}$, $0\le s\le D$, survive. The endpoint terms vanish in $(1+x^2)J_p'=p(J_{p-1}+xJ_p)$. Elimination gives $(1+x^2)J_p''+2xJ_p'=p(p+1)J_p$. The initial cosine moments give
$[x^k]J_p=2^k\sqrt\pi\,\Gamma((p+k+1)/2)/(\Gamma(k+1)\Gamma(1+(p-k)/2))$ by the two-step Taylor recursion. Dividing the contribution of $J_{4+2s}$ by the common prefactor leaves $\prod_{h<s,\,h\ge0}(m+1+2h)\prod_{s\le h<D}(10+2h-m)$ by gamma shifts, including zeros by continuation.

## Limits

ARGUED. Different sectors must obey this ansatz. Logs or corrected orbits require another reduction. A two-step recursion divided by $Q(m)$ can fail at an accidental zero. The multipole calculations were not rederived.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. The Wilson character coefficients have no such finite orbit moment representation here.
