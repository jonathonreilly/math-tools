---
name: Graph obstruction to lifting an elliptic projection
does: Extracts residual extension data on two-torsion and detects when an étale quotient map can lift.
use_when: An involution has opposite signs on a subgroup and quotient in residue characteristic two.
kind: algebraic
field: Deformation theory
status: proved
checked: Codex · Checked the graph kernel and the étale vanishing argument. Existence of the lifted fixed subgroup and the hull calculation not rederived.
source: https://hexagonmath.org/2612.06636v1 Proposition 10, pp. 11–12, Theorem 18, pp. 19–21
found: 2026-12-26
---

## Statement

**PROVED**, linear part. Let $R$ be Artinian local with algebraically closed residue field of characteristic two. Let $0\to F\to A\xrightarrow{\rho} E\to0$ be an extension of elliptic schemes with an involutive group automorphism $\sigma$ acting by $+1$ on $F$ and $-1$ on $E$. Assume a marked split special fiber $A_0=E_0\times F_0$ with $\sigma_0=(-1,1)$. There is a unique $a:E\to A$ with $a\rho=1-\sigma$. Put $h=-a|_{E[2]}:E[2]\to F[2]$. Then
\[
 A\simeq(E\times F)/\operatorname{graph}(h)
\]
via $(e,f)\mapsto a(e)+f$. If a homomorphism $g:A\to C$ to an elliptic scheme lifts on the special fiber a projection through $F_0$ followed by a degree-two étale isogeny, then $h=0$. Conversely $h=0$ gives the product projection to $F$ and hence a lift if the quotient of $F$ is supplied.

## Why it works

**CHECKED.** Factor through $\rho$ since $1-\sigma$ kills $F$. Then $\rho a=[2]$, giving fppf surjectivity and the asserted kernel. **CITED** rigidity of homomorphisms implies $g\sigma=g$ by reduction, so $ga=0$. The kernel of $g|_F$ is finite étale by the fiber criterion for the lifted isogeny. The map $h$ factors through this kernel and reduces to zero. Formal étaleness forces zero over the nilpotent thickening.

## Limits

Use group schemes, since geometric points miss the obstruction. For the paper's classical Igusa quotient the affine translation still satisfies $(1+\sigma)c=0$. When split, $c_F$ reduces to a nonzero two-torsion point and generates the required étale subgroup. Duality identifies the obstruction with the formal point whose coordinate is $s$. The unpointed deformation ring is a hull.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A quotient of compact gauge groups supplies neither the nilpotent deformation nor the étale kernel used here.
