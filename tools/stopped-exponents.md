---
name: Recovering a decay exponent from a stopped weight
does: Turn a first-moment estimate with a degenerating weight into near-sharp uniform decay.
use_when: A restart inequality loses control near boundary states but survival there already costs a small power.
kind: multiscale
field: Multiple Schramm–Loewner evolution
status: proved
checked: CHECKED by Codex by factoring the Hölder powers and solving both recurrences
source: https://hexagonmath.org/2612.07444v1 §3 stopping proposition and iteration, §§4–7 inputs
found: 2026-12-28
---

## Statement

PROVED as the iteration in §3. Here is the argument with its inputs isolated. On a metric state space take bounded continuous $G>0$, $0\le f(z,r)\le1$ for $0<r<1$, and $f\le B_0 G^t$ for $r\le s_0<1$, $0<t<1$. For each $z$ and $0<r<\rho<1$ suppose there is a subprobability $K$ with
\[
 K1\le f(z,\rho),\quad KG\le A\rho^a G(z),\quad
 f(z,r)\le K\psi
\]
for every bounded continuous majorant $\psi(w)\ge f(w,r/\rho)$. Here $A\ge1,a>0$ are fixed. For $s_n=s_0^{2^n}$ and $r\le s_n$,
\[
 f(z,r)\le B_n G(z)^{g_n}r^{b_n},\quad
 g_n=1-(1-t)^{2^n},\qquad b_n=a[1-(1-t)^{2^n-1}].
\]
Thus any fixed positive loss in both exponents suffices uniformly at small radii.

## Why it works

Set $\rho=r/s_n$ at step $n+1$. Use $B_ns_n^{b_n}G^{g_n}$ as majorant. Hölder bounds $KG^{g_n}$ by $(KG)^{g_n}(K1)^{1-g_n}$. The second factor retains the old survival estimate. This squares the deficit of $g_n$ and multiplies the deficit of $b_n$ by $1-g_n$. Take
$B_{n+1}=B_n^{2-g_n}A^{g_n}s_n^{b_n-b_{n+1}}$.

In the paper the state is six cyclic marks on a disk, paired as neighbors. Three global SLE curves with $4<\kappa<8$ must all hit the central disk. Stop successively at radius $\rho$ before any required mark is lost. A partition-function ratio and the conformal radius yield $A=4^a$, $a=(144-(\kappa-4)^2)/(8\kappa)$. Confinement for a short free arc supplies the initial power.

## Limits

CHECKED the exponents and constants with arbitrary $A$. I did not reprove the curve resampling, martingale or short-arc bounds. A weight with no initial power control can conceal a nondecaying class. The iteration alone gives no bounded prefactor at exponent $a$.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open. Use $r=e^{-T}$ in physical time and ask for a positive kernel propagating a connected two-slice signal, with $G$ small on nearly singular boundary data. The physical decay rate would come from $KG$, not from the bootstrap. Test an invariant commuting-holonomy class first. If it survives with unit weight or if the initial exponent tends to zero with the mesh, stop. The same test applies to weak compact U(1).
