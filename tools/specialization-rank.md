---
name: Forcing generic rank by a chain of torsion-free specializations
does: Convert the depth of a parameter chain and growth of one terminal fiber into positive noncommutative rank.
use_when: The parameter action is transported by an exact functor and direct flatness over parameter space is unknown.
kind: algebraic
field: Iwasawa theory
status: proved
checked: CHECKED by Codex using finite differences of length functions and cyclic torsion quotients.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Unrestricted-pro-modularity-at-the-prime-two-October-6-2026/two-adic-promodularity.pdf §4, rank over the Iwasawa algebra
found: 2026-12-26
---

## Statement

**PROVED mechanism.** Let $\mathcal O$ be a complete DVR with uniformizer $\pi$ and residue field $k$. Take a Noetherian local Ore domain $\mathscr A$ over $\mathcal O$ with maximal ideal $\mathfrak a$ and $\operatorname{gr}_{\mathfrak a}\mathscr A=k[X_1,\ldots,X_d]$ in degree-one generators. Assume good induced filtrations with Artin–Rees and eventual polynomial growth of $\mathcal O$-lengths $H_M(n)=\ell(M/\mathfrak a^nM)$ for finite modules. Suppose nonzero finite left modules $M_0,\ldots,M_l$ have $M_{i+1}$ a quotient of the cokernel of an injective endomorphism of $M_i$. Require $\pi$ injective on $M_l$ and $M_l/\pi M_l$ infinite-dimensional over $k$. Then $\deg H_{M_0}\ge l+2$. If $l+2=d$, $M_0$ has positive rank.

**PROVED construction.** In the paper $d=4$. Take a finite torsion-free parameter module over a complete local domain, follow a chain of primes from zero to a coefficient point and at each step reduce and divide out torsion over the new domain. Transport by an exact block equivalence to modules over $\mathcal O[[K]]$. The indispensable assumptions are that all actions commute, the transported modules are finite over this algebra, and the last point gives the stated infinite reduction.

## Why it works

**CHECKED.** Before transport each new generic fiber is nonzero by full support and Nakayama. Any element of the next prime outside the preceding one acts injectively before reduction. For its transported injection $f$, Artin–Rees gives $fM\cap\mathfrak a^nM\subset f(\mathfrak a^{n-c}M)$. Subtract lengths to bound the cokernel by $H_M(n)-H_M(n-c)$. Each such passage costs at least one degree. Apply this also to $\pi$ at the end. Infinite reduction excludes bounded length by Nakayama. A rank-zero module has a finite filtration by cyclic torsion quotients, each killed on its graded generator by some nonzero initial form. Polynomial growth then has degree at most $d-1$.

## Limits

No uniform constants in the Hilbert functions are obtained. A finite terminal reduction loses the extra degree. The local block equivalence and the existence of the required nonexceptional coefficient point rely on CITED inputs not checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A lower bound on rank does not control the sum of small transfer eigenvalues.
- Higher-dimensional Fontaine–Mazur (2026-12-26) — ARGUED, untested. Count the actual available steps and terminal degree against the dimension of the local Iwasawa algebra first.
