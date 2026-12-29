---
name: Repeated pruning of a size-biased branching process
does: Improve a near-critical survival bound by discarding escaped mass at every step of a concave recursion.
use_when: Following only one leaf costs an exponential factor but log multipliers are symmetric after size bias.
kind: multiscale
field: Random quantum trees
status: proved
checked: CHECKED by Codex for the killed iteration, return probability and Hölder cost
source: https://hexagonmath.org/2612.07448v1 §§5–6, one-arm law and multi-scale subsolution, §7 for Haar moments
found: 2026-12-28
---

## Statement

PROVED in the quantum recursion. CHECKED sufficient conditions. Let $T$ combine iid inputs through a symmetric probability kernel $K$ on $[0,M]$, $K(0,0)=\delta_0$, preserving increasing concave order. Suppose random $A>0,R\ge0$ under $P$ satisfy $m=2E_P A>1$. Under $dQ=2A\,dP/m$ assume $\log A$ is symmetric, $E_Q(\log A)^2\le\sigma^2$ with $\sigma>0$, and $E_QR\le B$. Fix $0<\delta\le\min(M,1/2)$. For every increasing concave $f$ with $f(0)=0$ and $0<x\le\delta$, require
\[
 Kf(x,0)\ge (1-\delta) E_P[(1+2\delta R)^{-2}f(xA)\,1_{\{xA\le\delta\}}],
\]
taking the integrand zero outside the event. Choose even $n\ge2$, $\Delta\ge2\sigma\sqrt{n/2}$, with
\[
 [(1-\delta)m e^{-4\delta B}]^n
 \left(\frac9{64(\Delta+1)}\right)^3\ge 2e.
\]
Set $a=\delta e^{-2\Delta}$ and $p=e^{-2\Delta}/(2nm^n)$. Then for every depth $j$ and $t\in[0,M]$,
$\int\min(x,t)\,dT^j\delta_M\ge p\min(a,t)$.

## Why it works

Keep a subprobability $\theta$ in $[b,\delta]$, $b=\delta e^{-4\Delta}$, with missing mass at zero. Start at $p\delta_a$. Drop the two-active contribution. Advance $x$ to $xA$ in the window with weight $(1+2\delta R)^{-2}$ and multiply by $2(1-|\theta|)(1-\delta)$. This is a lower law in increasing concave order. For iid steps under $Q$, let $S_j$ sum the log multipliers. Changing measure and retaining the window bounds each mass by $pm^n a/b=1/(2n)$. The product of all $1-|\theta|$ costs at most a factor two.

CHECKED. Split the walk in half. Kolmogorov's maximal inequality gives probability at least $3/4$ to stay within $\Delta$ for one half. Match its endpoint and the negative of the other half's endpoint in the same unit bin. Cauchy over at most $2\Delta+2$ bins and symmetry give probability at least $9/[64(\Delta+1)]$ for $E=\{\max|S_j|\le2\Delta,0\le S_n<1\}$. With $W$ the product of the random weights, Hölder gives $E_Q[W1_E]\ge Q(E)^3/(E_Q W^{-1/2})^2\ge Q(E)^3e^{-4\delta Bn}$. On $E$, $e^{-S_n}\ge e^{-1}$. Thus mass at least $p$ returns at or above $a$. Iterate the comparison and use that the trajectory from $\delta_M$ decreases.

## Limits

For $\varepsilon=\log m\downarrow0$ with fixed $M$ and bounded $B,\sigma$, choose $\delta=\varepsilon/(4+8B)$, $n$ just above $4\log(1/\varepsilon)/\varepsilon$ even, and $\Delta=2\sigma\sqrt{n/2}$. This gives $-\log(pa)=O(\sqrt{\log(1/\varepsilon)/\varepsilon})$. I did not verify the model's exact Haar integrals. Without the biased symmetry or an independent replacement return estimate the bound can fail.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. In a positive tree approximation this could detect persistent response across many scales. Test whether the size-biased log change is symmetric and whether shared faces spoil the product recursion. No such reduction of Wilson slabs is established.
- Reconstruction on trees (2026-12-28) — ARGUED, open. Try near a threshold where the critical one-child moment is explicit and a nonlinear loss admits an integrable multiplicative bound.
