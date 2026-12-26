---
name: Hankel gaps constrained by an ODE
does: Controls the spacing of nonsingular moment matrices from a differential equation for the generating germ.
use_when: One needs an invertible jet minor near a prescribed size without genericity of every minor.
kind: algebraic
field: Complex analysis
status: proved
checked: Codex · Checked the moment block argument, contact order and polynomial degree count. Not the full surface theorem.
source: https://arxiv.org/abs/2612.40979 §12 Lemma 12.1(1–2), pp. 112–113
found: 2026-12-26
---

## Statement

**PROVED.** Let $f$ be a nonrational analytic germ at zero. Set $c_i=[t^{i+1}]f$, $H_l=\det(c_{i+j})_{0\le i,j<l}$, $H_0=1$. There are arbitrarily large $l$ with $H_l\ne0$. If $f$ solves a fixed linear ODE of order $j\ge1$ with rational coefficients and rational forcing, successive such indices satisfy $l'\le jl+O(1)$. Constants can be uniform over ordinary centers of the same equation. In particular first order gives bounded additive gaps.

## Why it works

**CHECKED.** Pair $X^i,X^k$ by $c_{i+k}$. At a good index take the unique monic $Q$ of degree $l$ orthogonal to lower degrees. Let $l+b$ be the first power pairing nontrivially with $Q$ (otherwise a recurrence makes $f$ rational). $Q$ stays in the radical for intervening sizes, while adjoining $Q,\ldots,X^bQ$ gives an invertible anti-triangular block. Thus $l'=l+b+1$. With $q=t^lQ(1/t)$ and $p$ the truncation of $fq$ through $l$, $f-p/q$ has order $l+l'$.

Clear the equation to polynomial coefficients and insert $p/q$. Multiplying the residual by $q^{j+1}$ gives degree at most $(j+1)l+O(1)$ and order at least $l+l'-j$. If identically zero, a nonzero homogeneous solution has order at most $j-1$ at ordinary points. At a fixed singular center the first nonzero indicial polynomial bounds possible high integral orders.

## Limits

The equation is fixed. Growing order or coefficient degrees destroy uniformity. Nonrationality matters even if initial minors look regular.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** Test whether a partition-function response has a fixed-order linear equation with bounded coefficient degrees over the whole family. A separate finite-lattice equation at each size cannot supply this.
