---
name: Marking only components that see a twist
does: Turns a parity obstruction, a packing bound and a zero-free marking disk into an exponentially small relative twist response.
use_when: Winding objects of length cost occur in both partition sums and only some can see a change of period.
kind: comparison
field: Constructive quantum field theory
status: proved
checked: Codex checked the parity argument and product estimate on paper and inspected the estimates PDF. The gas nonvanishing theorem and Lean were not checked.
source: https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov, Goldstein and Guevara, §12.7, Lemmas 12.11–12.12, pp. 100–101, estimates p. 125.
found: 2026-12-28
---

## Statement

On a cubic three-torus of side $n$ in blocks, suppose two absolutely summable expansions are over configurations of components occupying disjoint nonempty sets of blocks. Each ordinary component carries a mod-two closed link cochain supported on links touching its blocks. Mark it if its period in a fixed direction is odd. Also mark every exceptional component, assumed to meet every parallel line of blocks. Suppose the sums restricted to configurations with no marks agree. Multiply each marked component by $z$ in both sums. Suppose the resulting $Z_\pm(z)$ have no zeros in $|z|\le\rho$, $\rho>1$. Then
\[
 \tfrac12|1-Z_-(1)/Z_+(1)|
       \le \tfrac12[(1+2/(\rho-1))^n-1].
\]
For $\rho=e^{3u/4}$, $u\ge4n^2$, the bound is at most $1/(e^{u/2}-1)$.

## Why it works

A strip between neighboring lines has even coboundary sum. Odd period forces an occupied block on all $n^2$ parallel lines. At most $n$ marked components fit on any one line. Both polynomials have degree at most $n$ and the same nonzero constant term. Pair reciprocal-root factors, padding by ones. Each ratio at one differs from one by at most $2/(\rho-1)$. For the last bound use $2n/(\rho-1)\le1$, $e^x-1\le2x$ there and $e^{u/4}\ge2n$.

## Limits

The cochain in the paper is obtained after subtracting local wire fillings. The large disk is a separate estimate. The same proof permits cancelling common factors first if the reduced degrees and matching constant terms are retained.

## Tried on

- Four-dimensional SU(2) (2026-12-28). Worked as an obstruction when reversed. See astra63-polyakov.md §§2–3. Uniform marking of raw components fails. A test marking only residual periods after summing local boundaries remains open.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
