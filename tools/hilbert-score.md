---
name: A Hilbert function budget for adaptive revelation
does: Bound total absolute changes in a conditional acceptance probability by twice polynomial degree.
use_when: A Boolean event is nonvanishing of a low-degree polynomial, possibly over a finite field.
kind: bound
field: Analysis of Boolean functions
status: proved
checked: Codex by hand, checked the ball bounds and adaptive extension
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000148-forrelation-not-in-ac0p/tex/score.tex#L3-L58 (Hilbert score and single-coordinate losses)
found: 2026-12-22
---

## Statement

PROVED for fixed order, CHECKED also for adaptive order. Let $F=1_{\{P\ne0\}}$ for a polynomial of degree $\le d$ over any field on the uniform Boolean cube. Reveal one unused bit at each step in any order determined by previous values. For $M_j=\mathbb E[F\mid\text{first }j\text{ reveals}]$,
$$\sum_j\mathbb E|M_j-M_{j-1}|\le2d.$$

## Why it works

CHECKED. With $m$ bits left let $w_r=\dim(P V_r)$ for Boolean-cube functions $V_r$ of degree $\le r$, $V_{-1}=0$. Use
$$s=(1-q)(1+q)^{-m}\sum_{r\ge0}q^rw_r,\quad 0<q<1.$$
Interpolation on any radius-$r$ ball is triangular in monomials centered there. Counting accepted points on such a ball gives a lower bound on $w_r$. A radius-$(r+d)$ ball determines every element of $PV_r$, giving the upper bound by its accepted points. Average centers to get $M\le s\le q^{-d}M$ and $s\le1$.

For any next bit, freely interpolate on one half then multiply by that bit to adjust the other at cost one degree. Thus $s\ge(s_0+qs_1)/(1+q)$ and the same lower bound holds with $s_0,s_1$ exchanged. Expected loss is at least $(1-q)|s_0-s_1|/[2(1+q)]$. Telescope down the actual tree, use $s-M\le d(1-q)$ at its root, and let $q\uparrow1$.

## Limits

No bound of this form on arbitrary conditional laws. At level two even a real linear polynomial vanishing on the middle slice can have diverging total absolute pair coefficients. The paper's stronger argument uses idempotence.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For independent auxiliary sign flips, check the degree of an exact event detecting a winding obstruction. A growing degree or a reweighting that removes the fair-bit law kills a uniform bound. No direct pressure estimate.
