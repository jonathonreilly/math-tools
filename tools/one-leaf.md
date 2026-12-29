---
name: Persistence of a nonlinear tree recursion from one active leaf
does: Turn a truncated moment along a single branch into a uniform lower bound over all depths.
use_when: The recursion preserves increasing concave order and has an absorbing zero input pair.
kind: local-to-global
field: Random quantum trees
status: proved
checked: CHECKED by Codex on the concave comparison, binomial factor and all-depth extension
source: https://hexagonmath.org/2612.07448v1 §§3–6, Born-rule concavity, one-leaf criterion and walk window
found: 2026-12-28
---

## Statement

PROVED. Let a symmetric binary probability kernel $K(x,y;dz)$ on $[0,M]$ satisfy $K(0,0)=\delta_0$. Suppose it maps bounded increasing concave tests to separately increasing concave functions of the inputs. Let $T$ combine independent inputs of the same law, $K_1 f(x)=Kf(x,0)$, $\phi_t(x)=\min(x,t)$. If for some $0<a\le M$, $n\ge1$, $N=2^n$,
\[
 N(K_1^n\phi_a)(a)\ge2a,
\]
then for every $j\ge0$ and $t\in[0,M]$,
$\int\phi_t\,dT^j\delta_M\ge (2N)^{-1}\min(a,t)$.

## Why it works

Set $p=1/(2N)$ and $\nu=(1-p)\delta_0+p\delta_a$. Normalize any increasing concave test by $f(0)=0$. It dominates $f(a)\phi_a/a$. Retain just the $Np(1-p)^{N-1}$ chance of exactly one active leaf. Its response is $K_1^n$ and $(1-p)^{N-1}\ge1/2$. Thus $T^n\nu$ dominates $\nu$ in increasing concave order. Order preservation iterates and the trajectory from $\delta_M$ decreases, filling in the intermediate depths.

In the application a qubit outcome has unnormalized matrix $R$ and probability $\operatorname{tr}R$. The perspective $\operatorname{tr}R\, f(\lambda_{\min}(R)/\operatorname{tr}R)$ is concave, defined as zero at zero. Linearity in each input and unitary symmetry give the order. To test the single branch the paper biases by the linear response coefficient. Its log becomes a symmetric random walk under that law. Restrict to walks in a window to control the nonlinear error.

## Limits

CHECKED the leaf comparison for arbitrary $M$, including the step from multiples of $n$ to all depths. It gives only $a/2^{n+1}$ for the mean. I did not rederive the model-specific Haar integrals. Forced outcomes without the trace weight need not preserve concavity.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested falsifier. In a proposed binary blocking of residual boundary information, a passing one-branch test contradicts decay from maximal data. Test independence of sibling interiors given the retained state first. Wilson blocks sharing unrecorded face data generally lack that property.
- Reconstruction on trees (2026-12-28) — ARGUED, candidate lower bound in models with nonlinear message updates ordered by concave tests.
