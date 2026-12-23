---
name: Recycling a summed register by affine interpolation
does: Eliminate a polynomial block without adding another full summation register.
use_when: A target block is independent of the current summation variable and line degree is below the field period.
kind: algebraic
field: Circuit depth
status: proved
checked: Codex by hand, checked the change of variables and sharp degree boundary
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000160-circuit-size-to-depth/tex/identity.tex#L101-L161 (Register elimination, degree and sum lemmas)
found: 2026-12-22
---

## Statement

PROVED, one-step form. Let $F$ have order $q$ a power of two, $x\in F^m$, and let $L:F^m\to F^b$ be any decoding map. For $\Psi:F^m\times F^b\to F$, assume each $\lambda\mapsto\Psi(t,L(x+\lambda t))$ has a polynomial representation of degree $<q-1$. Then
$$\sum_{t\in F^m}\Psi(t,L(x))=
\sum_{\lambda\in F^\times}\sum_{s\in F^m}\Psi((s+x)/\lambda,L(s)).$$
An additive projection may be applied to the whole identity.

## Why it works

CHECKED. For fixed $t$, summing over nonzero $\lambda$ kills every positive power through $q-2$ and retains the constant since $q-1$ is odd. For each such scalar the map $t\mapsto s=x+\lambda t$ is bijective. The same register now supplies the trial block and recovers the previous register. In the paper bits are packed in a subfield of order $2^u$ inside one of order $2^{2u}$. The trace decoder costs degree $2^{u-1}$, so a test degree $D$ needs $D2^{u-1}<2^{2u}-1$. Giving distinct registers within a group of stages the high degree weight until used prevents paying the entire degree growth at every stage.

## Limits

At degree $q-1$, take $m=1$, $x=0$, identity decoder and $\Psi(t,y)=y^{q-1}$. The sides are zero and one. Replacing the register is exact only inside the sum. I did not check the uniform machine simulation.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. The power sums cancel in characteristic two, which cannot preserve positive real Boltzmann weights.
- Circuit depth reduction (2026-12-22) — ARGUED, open. Test whether schedules reusing fewer registers can still keep the line degrees below the field period.
