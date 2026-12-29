---
name: Removing embedded points after Hilbert function persistence
does: Turns a plateau in first differences into containment in a pure curve.
use_when: An ideal truncation gives the right degree but may retain zero-dimensional components.
kind: rigidity
field: Algebraic geometry
status: proved
checked: CHECKED by Codex — verified the finite-support argument and the plateau count.
source: https://hexagonmath.org/2612.09621v1 §§2–4, truncation lemma and residual separator
found: 2026-12-28
---

## Statement

PROVED. Let $Z\subset\mathbb P^n$, $n\ge2$, be nonempty finite over an algebraically closed field, with saturated ideal $I$. Suppose every subscheme of length $\operatorname{length}(Z)-1$ has the same degree-$\ell$ equations as $Z$, $\ell\ge1$. Write $u_i=H_i-H_{i-1}$ for the first differences of the coordinate Hilbert function with $H_{-1}=0$. For $1\le q\le\ell$, let $Y$ be cut out by the forms in $I$ of degrees at most $q$. If $u_q=u_{q+1}=s$ with $1\le s\le q$, $Y$ is a pure degree-$s$ curve containing $Z$. If $u_q=q+1$ and $u_{q+1}\ge q+2$, $Y$ is a plane containing $Z$.

## Why it works

Take a general hyperplane avoiding associated points. CITED Macaulay and Gotzmann give persistent section dimensions $s$ or $r+1$ in degrees $r\ge q$. The section of length $s$ has full evaluation there, or the degree-one section is a line. Section equations lift. The ideal exact sequence and Serre vanishing yield $H^1(\mathcal I_Y(q))=0$.

CHECKED. If a nonzero finite-support ideal on $Y$ maps to zero on $Z$, lift a nonzero twisted section to a degree-$q$ form. It belongs to $I_q$, hence vanishes on $Y$, impossible. Otherwise the image contains a one-dimensional socle ideal. Lift its generator and multiply by the hyperplane equation to power $\ell-q$, obtaining a forbidden separator. In the surface case the kernel of restriction to the reduced plane misses the general section, so has finite support.

## Limits

Testing only reduced points misses socle directions. For $1\le a\le b$, $a+b=\ell+3$, excluding curves of degree below $a$ gives $u_i\ge\min(i+1,a,\ell+2-i)$ through $\ell+1$. A deficit starts a nonincreasing positive tail too long to avoid a plateau. I did not check the full converse or any accompanying formalization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. A truncation of the algebra of observables has no supplied all-socle separator hypothesis.
