---
name: Suppressing spectral leakage by shifting one Sylvester block
does: Bounds leakage of an entire spectral subspace through nested energy cuts despite large adjacent couplings.
use_when: The high compression has a floor and only long energy jumps decay.
kind: decay-and-gaps
field: Many-body spectral theory
status: proved
checked: CHECKED by Codex by optimizing the shift, deriving a finite-step rate and testing a two-level obstruction.
source: https://hexagonmath.org/2612.08184v2, Section Comparison of spectral subspaces, Exponential tails in bare energy, proposition on one-sided comparison
found: 2026-12-26
---

## Statement

PROVED. For finite-dimensional Hermitian $H\ge0,W$, put $R_s=1_{(s,\infty)}(H)$ and $Q=1_{(-\infty,E]}(W)$. For $n>0$, $0<\theta<\kappa$, $a,B,\Delta>0$ suppose
\[
R_{\theta n} W R_{\theta n}\ge(E+\Delta n)R_{\theta n},\qquad
\|R_s W(I-R_{s-l})\|\le Bn e^{-al}\quad(s\ge\theta n,\ l\ge0).
\]
Set $q=B/\sqrt{B^2+\Delta^2}$ and $b=B\Delta/(B^2+\Delta^2)$. Take $h,\mu>0$ with $z=e^{\mu-ah}<1$ and $e^\mu(q+bz/(1-z))\le1$. Then
\[
\|R_{\kappa n}Q\|\le\exp[-\mu\lfloor(\kappa-\theta)n/h\rfloor].
\]
For constants fixed in $n$ such choices always exist, first taking $h$ large and then $\mu$ small. This proposition is independent of the stabilizer-rank premise elsewhere in the paper.

## Why it works

For $T_j=R_{\theta n+jh}$, $r_j=\|T_jQ\|$, let $X,Y$ be $T_j,T_{j-1}-T_j$ restricted to the range of $Q$. Invariance gives $AX-XD=-CY+Z$, with $A$ the high compression of $W/n$, $D$ its low restriction, $C$ the adjacent coupling. Earlier strips cost $\|Z\|\le B\sum_{p\ge1}e^{-aph}r_{j-p-1}$. Add $gX$ on both sides. The ordered spectral separation in the Sylvester inverse is now $\Delta+g$. Since the stacked column $(X,Y)$ has norm $r_{j-1}$, the first row operator $[gI,-C]$ costs at most $\sqrt{g^2+B^2}$. CHECKED the squared ratio is minimized at $g=B^2/\Delta$ by differentiation. This gives $r_j\le q r_{j-1}+b\sum_{p\ge1}e^{-aph}r_{j-p-1}$. Substitute $r_i\le e^{-\mu i}$ starting at $i\le0$ to obtain the stated test.

## Limits

This estimates an angle. The low spectrum can still have arbitrarily many states. CHECKED coupling levels $0,n$ by a fixed off-diagonal $\zeta n$ for fixed real $\zeta\ne0$ leaves ground-state upper weight $(1-1/\sqrt{1+4\zeta^2})/2$, violating exponential jump decay. I did not verify the paper’s full quantum-double application.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED first test a bare gauge-invariant excitation filtration against a blocked positive transfer operator. Verify the high compression and jump norms separately, and use a trace budget on the remaining low space. The finite-rank transfer estimate and failure tests in coverage.md give one way to do this. CHECKED multiplication by a simple winding trace jumps across every link of the loop in the filtration counting nontrivial links. This rules out a fixed-strength single-loop application. The transfer case remains open. A growing charge cutoff can destroy both the rate and the trace budget.
