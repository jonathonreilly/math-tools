---
name: Selecting a translation direction after conditioning
does: Get near-invariance in one direction per component of a mixture from cancellation at large-denominator frequencies.
use_when: Full equidistribution is too strong but a bad set is thin along every straight segment.
kind: concentration
field: Harmonic analysis
status: proved
checked: CHECKED the order selection, determinant argument, smoothing loss and averaging over directions by hand. The Galois lifting argument is not verified here.
source: https://hexagonmath.org/2612.07056v2 §4 Lemma 4.1 and Proposition 4.2 pp. 13–16, §6.3–6.4 pp. 23–25
found: 2026-12-26
---

## Statement

PROVED, extracted Fourier step. On $\mathbb T^D$ with the flat metric, $D\ge1$, let $V,W$ be torsion vectors of joint order $H$, the least positive integer killing both. For $k\in\mathbb Z^D$, write $q(k)$ for the joint order of $k\cdot V,k\cdot W$ modulo one. Suppose $\nu$ is a probability with $|\widehat\nu(k)|\le C q(k)^{-1/8}$. Then a real unit vector $e=e(\nu,V,W)$ works simultaneously for every Lipschitz $f$ and real $s$,
$$\left|\int(f(x+se)-f(x))\,d\nu(x)\right|
\le C_D(1+C)(\|f\|_\infty+\operatorname{Lip} f)H^{-1/(64D^2)}.$$
Consequently a finite mixture with these bounds and $H\ge H_0$ gives $\int f$ at most $\epsilon$ plus the displayed error with $H_0$ if $\int_0^1 f(x+se)\,ds\le\epsilon$ for every $x$ and every direction used.

PROVED source of the hypothesis. A uniform quadratic progression $x+jV+\binom j2W$, $j\bmod 2H$, suffices. The paper also uses $x+(s-1)V+(s^2-1)W$ with $s$ uniform over fixed $m$th powers of units modulo $H$, with constant depending on $m$.

## Why it works

CHECKED. For the first progression write the two frequencies as $A/q,B/q$ in lowest joint terms. The complete sum modulo $2q$ has coefficients $2A-B,B$. Translation forces $\gcd(B,2q)\mid 2A-B$ for a nonzero sum. Squaring and summing first over the starting point gives squared magnitude at most $\gcd(B,q)/q\le2/q$ in the nonzero case.

Set $M=\lfloor H^{1/(32D^2)}\rfloor$, $Q=H^{1/(2D)}$. Low frequencies of sup norm at most $M$ with $q<Q$ cannot span for large $H$. Otherwise multiply $D$ independent rows by their $q$'s. The determinant kills both vectors by the adjugate identity, yet its size is at most $D!M^D Q^D<H$. Choose $e$ perpendicular to this span. Product Fejér smoothing costs $O_D(M^{-1/2}\operatorname{Lip} f)$ by the kernel's second moment. Only the remaining frequencies contribute, at most $O_D(CM^D Q^{-1/8}\|f\|_\infty)$. Integrate in $s$ before averaging the components.

CHECKED separate order shortcut from §4.1. If $N$ is the least multiple making $z$ invariant under a finite group of additive automorphisms, a random translate difference has order at least $\sqrt N$ for some group element. For each $p^a\parallel N$ the stabilizer of $(N/p)z$ is proper, so the full $p^a$ occurs with probability at least half. Sum expected logarithms without assuming independence.

## Limits

ARGUED. That shortcut alone does not give a decomposition of the orbit law. The paper uses conditional unipotent or scalar progressions with $H\gg\sqrt N$ to obtain exponent $1/(128D^2)$. Its second exponential sum estimate and arithmetic inputs have not been independently established here. Direction-dependent thinness must hold for the selected directions.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, no direct use. A torus of commuting link angles alone has flat directions and also occurs in the abelian control. The exponent vanishes if dimension tracks volume.
- Quantitative equidistribution near divisors (2026-12-26) · PROVED application in §6. A segment sublevel bound is applied only after removing a lower-dimensional exceptional locus.
