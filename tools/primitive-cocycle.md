---
name: Eliminating a primitive defect by comparing words
does: Reduce an all-orders coherence identity to its quadratic coefficient once the first possible error is a free additive two-cocycle.
use_when: Two group-like expressions agree at low degree and overlapping factorizations impose a cocycle equation on the first error.
kind: rigidity
field: Associators and formal Lie series
status: proved
checked: Codex proved the free cocycle vanishing by word coefficients and checked the quadratic constant, without deriving the four-pentagon identity
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/furusho-pentagon-hexagon.html §§4–7, FA 1.1, 1.3–1.6, 1.8 and 2.4–2.5
found: 2026-12-28
---

## Statement

CHECKED. Work in the free associative algebra over a characteristic zero field with letters primitive, $\Delta x=x\otimes1+1\otimes x$ and similarly for other letters. Suppose $G(x,y)$ is homogeneous of degree $n\ge2$, primitive and satisfies
$$G(x+y,z)-G(y,z)=G(x,y+z)-G(x,y)$$
in three free letters. For $n=2$ it is a scalar times $[x,y]$. For $n\ge3$ it vanishes.

PROVED (application). Let $\Phi$ be a complex group-like series in two letters with constant one. In the completed chord algebra take degree-one $t_{ij}=t_{ji}$ for distinct indices. Chords on disjoint pairs commute and $[t_{ij},t_{ik}+t_{jk}]=0$ for distinct $i,j,k$. Suppose
$$\Phi(t_{12},t_{23}+t_{24})\Phi(t_{13}+t_{23},t_{34})
=\Phi(t_{23},t_{34})\Phi(t_{12}+t_{13},t_{24}+t_{34})\Phi(t_{12},t_{23}).$$
Then $\Phi_1=0$, $\Phi_2=\gamma[x,y]$, and $\Phi(y,x)\Phi(x,y)=1$. For **both** roots $c^2=6\gamma$,
$$\Phi(Q,U)e^{cQ}\Phi(P,Q)e^{cP}\Phi(U,P)=e^{c(P+Q)}$$
for free $P,Q$ with $U=-P-Q$, and for $(P,Q,U)=(t_{23},t_{13},t_{12})$ or $(t_{12},t_{13},t_{23})$. These are the two hexagons with parameter $\mu=2c$, allowing zero.

## Why it works

CHECKED. Setting a letter to zero eliminates pure words. Index a mixed binary word by the nonempty proper subset of positions occupied by its first letter. For nested such subsets $S\subsetneq T$, compare the ternary word with $x$ on $S$, $y$ on $T\setminus S$ and $z$ elsewhere. Its two coefficients are $g_T,g_S$, so they agree. At $n\ge3$ all subsets connect through singletons and pairs. Thus $G=a((x+y)^n-x^n-y^n)$. In $\Delta G$ the coefficient of $x\otimes y^{n-1}$ is $na$, forcing $a=0$. At degree two primitivity only requires the two mixed coefficients to sum to zero.

For the application, comparing linear chords gives zero linear term. At degree two each of the three commutators gives $[P,Q]$, while the exponential product contributes $-c^2[P,Q]/2$ to the difference. The first nonzero difference of group-like series is primitive by subtracting coproducts. CITED. FA 1.5 obtains the displayed cocycle from four pentagons. Freeness of the three chords ending at one strand is essential. The word argument then rules out every later error.

## Limits

The vanishing step is a separate proof of the auxiliary result cited in §5. I did not check the chord embedding or all reordering in FA 1.5. One cannot compare individual words after imposing arbitrary matrix identities. In positive characteristic the argument dividing by $n$ fails. Formal equality alone gives no analytic remainder bound.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct gap estimate. For a proposed formal blocking identity test degree three in the free lifts before imposing SU(2) trace relations. A nonzero mixed-word discrepancy kills the primitive cocycle argument. Even a successful identity would still need cutoff-uniform analytic control.
