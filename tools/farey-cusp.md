---
name: Detecting a logarithmic cusp after modular cancellation
does: Certify failure of local Lipschitz regularity from two terms of rational neighbour asymptotics.
use_when: The leading divergent terms of a weighted pullback cancel and its weight varies with the point.
kind: rigidity
field: Quantum modular forms
status: proved
checked: Codex recomputed the coefficient including the derivative of the weight.
source: https://hexagonmath.org/2612.06577v1 §3 Theorem B(ii–iii)
found: 2026-12-26
---

## Statement

PROVED in the proof of B. Let $g(x)=(ux+v)/(wx+z)$ have integer entries and determinant $e=\pm1$. At reduced $r=a/c>2$ and $r'=g(r)=a'/c'>2$ with positive denominators suppose $Q$ on rationals has, at both points, the following expansion along neighbours $p/b$ with $pc-ab=\sigma=\pm1$, $b>0$, $h=|p/b-r|$, $L=\log(1/h)$ (prime all data at $r'$):
$$Q(p/b)=C_\sigma(r)-2\sigma L/c-2hL/a+O_r(h).$$
If $F(x)=Q(x)-e|wx+z|Q(gx)-\psi(x)$ extends continuously to $r$ and $\psi$ is locally Lipschitz there, then along those neighbours
$$F(p/b)-F(r)=-2\,\operatorname{sgn}(wr+z)\,vc\,hL/(aa')+O_r(h).$$
Thus $v\ne0$ rules out Lipschitz control even at this one point.

## Why it works

CHECKED. Put $s=\operatorname{sgn}(wr+z)$. The side becomes $e\sigma$, $h'=(c/c')^2h+O(h^2)$ and the weight is $c'/c+sw\sigma h$. The leading logs cancel. The remaining coefficient is $-2/a+2ec/(a'c')+2sw/c'$. Substitute $a'=s(ua+vc)$ and $c'=s(wa+zc)$ to obtain the formula. Continuity identifies the constant.

## Limits

The expansion is a hypothesis here. Continuity of the paper's defect is CITED. Neighbour sequences suffice to disprove Lipschitz regularity but give no expansion along arbitrary paths. An additional summand could cancel the cusp.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. The arithmetic side change and the forced next coefficient are absent.
