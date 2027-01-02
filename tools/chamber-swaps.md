---
name: Walsh positivity for two chamber walks
does: Orders unnormalized character coefficients term by term by sorting two shifted highest weights.
use_when: A tensor product adds or removes one box per step and summing over central translations spoils a determinant comparison.
kind: algebraic
field: Representation theory and lattice gauge theory
status: proved
checked: CHECKED the two-coordinate wall rule and a failure after imposing link constraints. The author reports Lean results for walks. No build here.
source: https://airr.science/papers/ARR-2026-7NQWT29VHP9Q4APX/ · Theorem 1, Lemmas 3–5, Corollary 7, Proposition 11 and §6
found: 2027-01-01
---

## Statement

**PROVED.** On $SU(N)$, $N\ge2$, write $W_\lambda$ for the coefficient of the ordinary irreducible character in $\exp(t\,\mathrm{tr}(U+U^\dagger))$, with no division by dimension. Put $\rho=(N-1,\ldots,0)$ and $w(x)=W_{x-\rho}$ on strictly decreasing $x\in\mathbb Z^N$, zero elsewhere. Integer translates by the all-ones vector are equivalent. Then for all $x,y$
$$
 [t^n]\{w(x\vee y)w(x\wedge y)-w(x)w(y)\}\ge0,\qquad n\ge0
$$
with coordinatewise maximum and minimum. In particular $W_{\mu+\omega_i}W_{\mu+\omega_j}-W_\mu W_{\mu+\omega_i+\omega_j}$ has nonnegative coefficients for dominant $\mu$ and fundamental weights $\omega_i,\omega_j$.

## Why it works

**PROVED.** Multiplying by the defining character or its dual gives unit steps in the strict chamber. The start set is $\rho+\mathbb Z\mathbf 1$. Use the exponential generating series so a product interleaves two walks. For fixed ordered coordinate pairs, take Walsh coefficients in the signs that exchange them. Moving either walker by the same unit step and summing preserves nonnegativity. At equality of the coordinates, odd terms cancel and even terms double. A wall on two coordinates has aligned and crossed indicators $a\ge b$, so acts by $(a+b)/2+(a-b)\sigma_i\sigma_j/2$. The same applies to a prescribed coordinate difference in the start set. Walsh inversion makes the aligned value maximal. Apply this to $\mu+\rho+\omega_i+\omega_j$ and $\mu+\rho+\mathbf1$ for the last assertion.

## Limits

**PROVED.** For $SU(3)$ dividing each coefficient by dimension reverses the mixed sign near zero and restores it at large $t$. The even orthogonal chamber has a wall which favors crossed pairs. **CHECKED.** For $SU(2)$ the lane's $t=\beta/4$. The inequality for label $j$ uses integer Dynkin labels, twice the spin.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Failed for facewise sorting.** Label the boundary of each of two elementary three-cubes sharing one face by fundamental representations, all other faces trivial, separately in two copies. Both admit singlets on every edge. Their minimum has a single square, their maximum three fundamental faces along each edge of that square. Odd tensor powers have no singlet. Any extension must deal with the projection at a link.
