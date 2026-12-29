---
name: Pointwise multipliers for Choquet oscillation
does: Recognize a multiplier by boundedness and a logarithmic oscillation cost on cubes.
use_when: The size functional is Hausdorff content so signed averages need not be linear.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex for power iteration, average comparison and the two scale tests
source: https://arxiv.org/pdf/2612.40723 Theorem 1.5, Lemmas 2.3, 2.6 and §§3–4
found: 2026-12-26
---

## Statement

PROVED. For $0<\delta\le n$ let $H(E)$ be the infimum of $\sum_j\ell(D_j)^\delta$ over countable families of standard half-open dyadic cubes in $\mathbb R^n$ whose union has interior containing $E$. Use $\int_Q v\,dH=\int_0^\infty H(Q\cap\{v>t\})dt$ for $v\ge0$. Put $M_Q(f)=\inf_c\int_Q|f-c|\,dH/H(Q)$. BMO consists of real locally absolutely integrable quasicontinuous functions with $\sup_Q M_Q(f)<\infty$, modulo null sets. Quasicontinuity means continuity off open sets of arbitrarily small content. Multiplication by $g$ preserves this space iff $g$ is quasicontinuous, essentially bounded for $H$, and
$$\sup_{a\in\mathbb R^n,r>0}(|\log r|+\log(2+|a|))M_{Q(a,r)}(g)<\infty$$
for closed axis cubes of center $a$, side $r$.

## Why it works

PROVED. Anchor the seminorm by local absolute integral on a unit cube (or an equivalent norm). Local convergence admits a common quasi-everywhere convergent subsequence by summable content of exceptional sets. A closed graph gives operator norm $A$.

CHECKED. On each fixed cube the integral of $|g|^k$ is bounded by $C_Q A^k\|1\|$ by iteration. Divide by $t^k$ and let $k$ grow for $t>A$. For the signed average defined by subtracting $H(Q)$ from negative-level superlevel contents, translation and subadditivity give $|f_Q-c|\le\int_Q|f-c|\,dH/H(Q)$. Compare $f_Qg$ with $fg$ using the oscillation triangle inequality. Test with $\log\max(2,|x|)$ on an outer subcube and $\log 2+\log^+(1/|x-a|)$ near $a$ to recover both weights. In reverse telescope on doubled cubes to control $|f_Q|$ by that weight times the anchored norm.

## Limits

CITED input includes Choquet subadditivity for this content. I did not reprove completeness and uniform test-function bounds. Subtracting the integral of the negative part can change the signed average.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use. Scale losses grow even if the underlying oscillation stays bounded.
