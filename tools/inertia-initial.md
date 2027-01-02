---
name: Fixing a component by a square-free initial form
does: Certify invariance of a local branch from one reduced relation even at an inseparable tangent cone.
use_when: A symmetry is trivial on the special fibre and the component has codimension one in a regular ambient chart.
kind: rigidity
field: Arithmetic geometry of character varieties
status: proved
checked: Codex checked the factor argument and the weight inequalities after the Frobenius translation.
source: [Rotation arcs on canonical components of Montesinos knots](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.85/montesinos-rotation-arcs.pdf) · §3.1 Lemma 3.1 pp. 5–6, Proposition 4.2 and §5.2 p. 12
found: 2026-12-29
---

## Statement

PROVED local criterion. Let $\mathcal O$ be a complete discrete valuation ring with residue field $k$. In $A=\mathcal O[[Z_1,\ldots,Z_s]]$ let an automorphism preserve an ideal $I$ and act trivially modulo the uniformizer. If some $h\in I$ has reduction with square-free nonconstant lowest weighted part for positive integral weights, the automorphism fixes every height-one prime containing $I$. For a component on a different chart require that the chosen prime and its putative distinct translate contract to distinct component primes. In the paper $s=5$ and a horizontal component has local dimension at least five in a six-dimensional ambient ring.

## Why it works

CHECKED. The regular local ring is factorial (CITED standard theorem). A moving prime and its translate give distinct irreducible divisors $f,\sigma f$ of $h$. Both reduce to the same nonunit, necessarily nonzero since $\bar h\ne0$. Initial forms multiply over a domain, forcing a repeated factor. No invariance of that particular $h$ is needed.

PROVED repair from §5.2. In characteristic $p$, suppose the relation is $X^a-R(X,V)V^b$ for powers $p\le a<b$ of $p$, $R$ a unit. If $R(0,V)-R(0,0)$ starts in degree $0<j<p$, adjoin $\lambda^a=R(0,0)$ and put $U=X-\lambda V^{b/a}$. Give $(U,V)$ weights $(b+j,a)$. Terms of the coefficient involving $X$ have weight at least $\min(b+j,b)>aj$ since $b/a\ge p$. The initial form becomes $U^a+cV^{b+j}$, $c\ne0$. Its $V$ derivative is a nonzero monomial coprime to it.

## Limits

A repeated initial factor is inconclusive. Higher codimension needs a different argument. I did not check the peripheral differential, finite sign quotient or descent at two.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. Coincident algebraic reductions constrain components, whereas weak-coupling pressure bounds require quantitative separation.
