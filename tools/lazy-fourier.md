---
name: A common lazy walk for arbitrary Fourier targets
does: Bounds pointwise mixing errors of heterogeneous integer sums by one return probability.
use_when: Many tests share the same bounded independent inputs but change their coefficients or targets.
kind: comparison
field: Random polynomials
status: proved
checked: Codex derived the character inequality and the normalized return bound
source: https://hexagonmath.org/2612.08103v1 §2.1, first lemma and proof
found: 2026-12-26
---

## Statement

**PROVED** for modular evaluations. **CHECKED** in the following slightly more general form. Let $X_j$ be independent integers supported in $[-B,B]$ with atoms at most $1-\sigma$, for integer $B\ge1$ and $0<\sigma<1$. Take $D=\operatorname{lcm}(1,\ldots,2B)$, $\lambda=\sigma/(2D^2)$, and independent $Y_j$ equal to $0,D,-D$ with probabilities $1-\lambda,\lambda/2,\lambda/2$. For any finite abelian group $V$, $a_j,t\in V$,
$$
\left|\Pr\{\textstyle\sum a_j X_j=t\}-1/|V|\right|
\le \Pr\{\textstyle\sum a_j Y_j=0\}-1/|V|.
$$
Sum this over an arbitrary list of coefficient vectors with a different target for each.

## Why it works

**CHECKED.** With $X'$ an independent copy, $1-|\widehat\mu(u)|^2$ averages $1-\cos(2\pi hu)$ over $h=X-X'$. For each nonzero $h$, telescoping the $D/|h|$ powers of $e^{2\pi ihu}$ gives a lower bound $(1-\cos(2\pi Du))/D^2$. Such differences have mass at least $\sigma$. Divide by $1+|\widehat\mu|\le2$ and multiply the resulting nonnegative character majorants. Fourier inversion with the trivial character removed gives exactly the return excess. In the paper the $a_j$ consist of powers of evaluation points.

## Limits

**CITED** there for the summed decay is the Breuillard–Varjú estimate, with exceptional low Mahler measure points excluded. I did not verify that input or the Galois conclusions. If $DV=0$ the comparison is vacuous. The lcm can make growing support very expensive.

## Tried on

- **Yang–Mills (2026-12-26), failed as a direct comparison.** Even independent central signs on SU(2) give $D=2$ for $B=1$, annihilating the whole parity quotient. The Wilson variables also interact. No nonabelian gain survives.
- **Irreducibility of random sign polynomials (2026-12-26), open as a technique.** Test many modular divisibility conditions after fixing a block exterior. First check whether the accumulated exceptional points already exceed the intended error.
