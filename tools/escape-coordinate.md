---
name: Adding an escape coordinate to a predual
does: Classifies isometric preduals inside a one-dimensional extension by measuring mass lost under local convergence.
use_when: A bounded observable survives along sequences that escape all compact tests.
kind: rigidity
field: Banach space theory
status: proved
checked: CHECKED the norm budget and quotient argument by hand.
source: https://hexagonmath.org/2612.05756v1 §§5–6, escape lemma and hyperplane classification
found: 2026-12-22
---

## Statement

PROVED. For real $E=BV(\mathbb R^n)$, $n\ge1$, with $N(u)=\|u\|_1+|Du|(\mathbb R^n)$, let $X\subset E^*$ be the norm closure of integration against compactly supported smooth functions. Put $q(u)=\int gu$ with $\|g\|_\infty\le1$. Assume $h_k\to0$ locally in $L^1$, $q(h_k)=1$ and $N(h_k)\to1$. Then $Z=X+\mathbb R q$ has dual isometric to $E\oplus_1\mathbb R$ by $(u,a)(x+cq)=x(u)+c(q(u)+a)$. The closed subspaces of $Z$ on which evaluation identifies $E$ isometrically with the full dual are precisely
$$Y_v=\{x+cq:x\in X,\ (x+cq)(v)=c\},\qquad N(v)\le1,$$
one per $v$. For $g=1$ take $h_k=k^{-n}\rho(\cdot/k)$ with smooth compactly supported nonnegative $\rho$ of integral one.

## Why it works

PROVED. The canonical $X$ is separable, has dual $E$ by evaluation and detects local $L^1$ convergence on bounded sets. The escaping sequence gives norm one to the coefficient functional. Restrict to $X$ to identify the first coordinate. By CITED Hahn–Banach and Goldstine, any unit dual element is approximated by evaluations on $N(u_k)\le1$.

CHECKED. On each ball keep the local integral and variation plus $|q(u_k)-\int_{B_R}gu_k|$. Their sum is at most one. Lower semicontinuity followed by exhaustion gives $N(u)+|a|\le1$. Each predual yields a contractive retraction $(u,a)\mapsto u+av$ whose kernel is the line through $(-v,1)$. Conversely the quotient norm is $\inf_a(N(u-av)+|a|)=N(u)$.

## Limits

ARGUED. Only preduals inside this extension are classified. I did not independently establish the compactness theorem for $X$.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. Separate a possible invisible spectral contribution before passing from a local hierarchy to a trace. Test whether bounded sequences escaping every local probe still carry unit trace mass. The exact additive norm budget is missing.
