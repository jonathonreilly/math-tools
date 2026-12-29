---
name: Three-point exclusion for a nonlinear inverse rule
does: Exclude every affine denominator over an infinite family by two contradictory slope bounds and certify survivors by endpoint enclosures.
use_when: A uniform-error minimax fit has a monotone inverse in a low-dimensional parameter and a discrete size parameter.
kind: computation-to-proof
field: Approximation theory
status: proved
checked: CHECKED by Codex. Recomputed the slope contradiction by hand. Lean checked a separate integer counterexample in work/Annuity.lean.
source: https://hexagonmath.org/2612.09646v1 §§2–5, three-yield tests, large terms, interval certificate and integer powers.
found: 2026-12-28
---

## Statement

PROVED. Put $P_n(x)=\sum_{j=1}^n x^{-j}$, $L=\log(n/P_n(x))$, $n\ge1$ integer, $1\le x\le1.16$. No $n\ge100$ admits a positive affine denominator $d=\alpha-\beta L$ on that interval with
$|\exp(L/d)-x|\le 3/24000$ everywhere. The paper extends exclusion to $n\ge15$ and supplies witnesses through 14.

CHECKED reusable test. At three increasing $L_i>0$ with $x_i>1+\epsilon$, set $\ell_i=L_i/\log(x_i+\epsilon)$, $u_i=L_i/\log(x_i-\epsilon)$ and $t=(L_2-L_1)/(L_3-L_1)$. Feasibility at these points is exactly intersection of $[\ell_2,u_2]$ with $(1-t)[\ell_1,u_1]+t[\ell_3,u_3]$. A strict separation excludes the whole family.

## Why it works

PROVED large-$n$ application. At $x=1.08,1.12,1.16$, write $w=L_2$. The geometric sum gives $w>2.4$, $w-L_1<0.406$, $L_3-w>0.287$. The paper encloses $d_1\ge12.974L_1$, $d_2\le8.833w$, $d_3\ge6.732L_3$. Hence
\[
4.141w/0.406-12.974\le\beta\le2.101w/0.287-6.732.
\]
CHECKED. At $w=2.4$ the left side exceeds $11.5$ and the right side is below $10.9$. The left slope exceeds ten and the right is below eight. No monotonicity of the optimum in $n$ is needed.

For upper certificates write $G=\exp(kL/(a-cL))$ with $k,a>0$, $c\ge0$ and $d=a-cL>0$. On $[u,v]$, enclose $G'=kaG J/(xP_nd^2)$, $J=\sum jx^{-j}$, by replacing each positive factor by its monotone endpoint bounds. Integrate the two constant bounds for $G'-1$ from the left endpoint and check both ends of the resulting lines.

## Limits

CHECKED one separate counterexample. At $r=12141/100000$, $Q=31r/(1-(1+r)^{-31})$, Lean checked $10^{10}<Q^{17}$, $Q<10$, $1.122^{20}<10$ and the final rational tolerance comparison. Thus $m=\log_{10}Q>10/17$ and $6m/(100-50m)>1/20$, giving an estimate above $1.122$ for $1+r$. Log monotonicity is a hand step. I did not replay the whole interval classification or the decimal enclosures in Lean.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested for eliminating a proposed two-parameter interpolation majorant. Reject on three certified couplings if the transformed bands separate. Passing three probes gives no uniform control of the Wilson trajectory.
