---
name: Critical sampling for conjugate-pair trace formulas
does: Convert a signed explicit formula to a finite symmetric matrix with controlled real-atom trace and an exact full-grid kernel.
use_when: Band-limited tests see complex frequencies paired by conjugation and positivity fails off the real axis.
kind: comparison
field: Harmonic analysis and number theory
status: proved
checked: Codex derived the identity by Fourier series and repaired the edge truncation argument by separating the exterior strip.
source: https://arxiv.org/html/2608.13637v2 §§2.2–2.3, Lemma 2.1, Propositions 4.1–4.3 and §5.2
found: 2026-12-22
---

## Statement

**PROVED** sampling identity. Let $L>0$, $\phi\ne0$ real, even and $C^2$ with support in $[-L/2,L/2]$. Write $f(z)=\int\phi(u)e^{-izu}\,du$, $\alpha_k=t+2\pi k/L$ for real $t$, $M=L\|\phi\|_2^2$. Then for all complex $z,w$,
\[
 \sum_{k\in\mathbb Z} f(z-\alpha_k) f(w-\alpha_k)
 =L\widehat{\phi^2}(z-w).
\]
For a finite index set $J$, let $v(z)=(f(z-\alpha_k))_{k\in J}/\sqrt M$. For real $z$, $\|v(z)\|\le1$. A finite conjugation-stable weighted set with equal nonnegative weights on conjugates gives a real symmetric $G=\sum_z m_z v(z)v(z)^\top$ with at most one positive direction per nonreal pair in its paired part.

If the functional $\sum m_z F(z)$ equals $\int F(s)\,d\nu(s)$ on these products for a real signed measure with all products absolutely integrable, then
\[
 \|G\|_F^2=\iint (v(s)^\top v(u))^2\,d\nu(s)d\nu(u).
\]
For an infinite explicit formula this applies to the whole sum when absolutely convergent. Estimate the discarded atoms separately.

## Why it works

**CHECKED.** Pair the Fourier coefficients of $\phi(u)e^{-i(z-t)u}$ with the opposite coefficients of $\phi(u)e^{i(w-t)u}$ on the length-$L$ interval. Evenness gives the two displayed samples, and bilinear Parseval gives the identity. The diagonal on the full grid equals $M$ even for complex $z$. Only a real $z$ allows a monotone truncation. Expand the finite trace of $G^2$ to get the second formula. Combine with [the inertia bound](inertia-budget.md).

## Limits

**CHECKED** edge repair for Proposition 4.2. Use its smoothed windows with $L=\log(T/2\pi)$, $M\asymp L^2$, $J=[0,\lfloor T L/(2\pi)\rfloor)\cap\mathbb Z$, $t=T$, $|\Im z|\le1/2$ and $O(L)$ weighted atoms per unit interval in $[T-\sqrt T,2T+\sqrt T]$. At $k=\lfloor TL/(2\pi)\rfloor$ an omitted sample can still be inside. For atoms **outside** $[T,2T]$, omitted samples can be arbitrarily close. Compare the retained diagonal with $1_{[T,2T]}(\Re z)$ first. Within one unit of either endpoint use the full absolute bound $O(\sqrt T)$ per normalized diagonal, from Parseval with conjugation and $e^{L|\Im z|}\le\sqrt T$. Further away, sum only samples on the wrong side. At distance $D\ge1$ their squared magnitudes after division by $M$ sum to $O(\sqrt T/(LD^3))$ by two integrations by parts and mesh spacing. The rounding displacement is at most one mesh. Summing these errors and adding $O(\sqrt T L)$ exterior atoms gives $O(\sqrt T L)$ trace error against the enlarged count. This argument uses the stated local density and transform bounds.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, no direct use seen.** A frequency grid of width $1/L$ misses smaller excitation scales without a uniform tail or exclusion estimate. The transfer trace has positive real weights. No signed dual formula with controlled second moment has been supplied.
