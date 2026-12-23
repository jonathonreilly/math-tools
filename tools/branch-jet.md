---
name: Valuation retained by a lifted first jet
does: Determine whether first variation at a branch point consumes a denominator.
use_when: A square-root lift conceals the multiplicity of a contact.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: none
source: [M16:424–507](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026/build/main.tex#L424-L507) and [M6:234–310](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/build/main.tex#L234-L310), [Methods L210–216](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L210-L216)
found: 2026-12-19
---

## Statement

Take a commutative $\mathbb Q_p$-algebra mapping onto $\mathbb C_p$ by $\theta$ with kernel $(\xi)$, $\xi\ne0$, $\xi^2=0$, $p>3$, $v_p(p)=1$. For two lifts of the same residue set $\partial(a,b)=\theta((a-b)/\xi)$. Let $\eta^2=p^rc$, $r$ a positive integer, $v_p(\theta c)=0$, and suppose second lifts of the same residues obey $\tilde p=p-\xi$, $\tilde\eta^2=\tilde p^r\tilde c$, $v_p(\partial(c,\tilde c))\ge0$. Then $v_p(\partial(\eta,\tilde\eta))\ge r/2-1$, with equality at $r=1$. Thus double contact suffices for integrality.

## Why it works

A lift of a nonzero residue is a unit, hence division by $\xi$ is unique modulo the kernel. Factor the difference of squares to get $2\theta(\eta)\partial(\eta,\tilde\eta)=r p^{r-1}\theta(c)+p^r\partial(c,\tilde c)$. The denominator costs $r/2$. For $\eta^2=1-n^2$ the two branches of $z^6=in+\eta$ detect the neighbors of $n$ while the twelve roots of unity detect its central factors.

## Limits

Simple contact can lose half a unit. The compatible multiplicative lifts and integral difference for the unit must be supplied. The M6 cover comparison separately charges primes of order three.

## Tried on

- Yang–Mills mass gap (2026-12-19): Untested. An observable value alone need not preserve its first variation. No valuation on the gauge data is supplied.
