---
name: Packing locally identical witnesses in the Boolean cube
does: Bounds the union of rare witness classes independently of their number.
use_when: Nearby sign patterns force the same geometric witness but directions cannot be enumerated.
kind: concentration
field: Geometric sieve theory
status: proved
checked: Codex derived the explicit packing factor and checked the determinant and primitive direction tests by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-Step-Walks-on-Gaussian-Primes-September-26-2026/paper.pdf §4, thin rectangle lemma and difference sampling
found: 2026-12-26
---

## Statement

**CHECKED** finite form of the **PROVED** argument. On the uniform $r$-cube, $r\ge1$, let each nonempty bad class have mass at most $e^{-a}$, $a>0$. If different classes have Hamming distance $>2h$ for an integer $h\ge0$, their union has mass at most
\[
\max\{e^{-a/2},(1+a/(2r\log 2))^{-h}\}.
\]

**PROVED** application. For $r$ distinct split primes $p_i\equiv1\bmod4$ in $[T,2T]$, $T\ge5$, choose independently one of the two conjugate Gaussian factors of each with equal probability. Let $P=\prod p_i$. An origin-centred rectangle of arbitrary orientation and half-sides $R\ge W\ge1$, $RW\le P^{1-d}$, $0<d<1/4$, meets $(\prod\pi_i)\mathbb Z[i]$ off zero with probability $\le C\exp(-cd^3r)$ for $d^3r\ge C_0$ (absolute constants).

## Why it works

A set of mass $u$ has at least $\log_2(1/u)$ outgoing edges per member on average by cube isoperimetry (proved by splitting into halves in the paper). Divide by $r$ for new vertices. Enlarge until mass reaches $e^{-a/2}$ or for $h$ steps. Either way growth is at least the reciprocal of the displayed bound. The enlarged sets are disjoint.

For signs differing at most $dr/4$ times, two witnesses have determinant divisible by the common norm $\ge P/(2T)^{dr/4}>2RW$, hence share a line. On a primitive integer direction $v$ at most one conjugate per prime divides $v$. For the product $B$ of primes whose chosen factor divides $v$, $\mathbb E\log B\le\log |v|$ by taking norms. Every witness on the line has length $\ge |v|P/B$, yet $\le\sqrt2P^{1-d}$. Hoeffding gives $a\gtrsim d^2r$. Use $h=\lfloor dr/10\rfloor$.

## Limits

A label must be unique even for two witnesses at the same vertex. Counting nearby labels with multiplicity breaks disjointness. The entropy enrichment that uses these signs also needs many *distinct* differences. The paper covers the torus spanned by two path chords with the difference of the interpolated paths (degree of absolute value one), then samples differences uniformly. I did not audit the complete schedule of scales.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed for independent centre signs.** A single link flip can change a plaquette sign. Labelling by the whole defect pattern gives distance one, and Wilson weights do not give uniform signs. No direct use.
- Boolean sensitivity and list decoding (2026-12-26) — **ARGUED, untested.** Seek a stable decoded label on a bad set. One close pair with different labels bounds the allowable enlargement radius.

