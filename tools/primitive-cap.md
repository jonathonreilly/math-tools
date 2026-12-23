---
name: Projective degree by a terminal lattice representative
does: Express line counts as a primitive quotient sieve on one cap and optimize via overlap.
use_when: Collinear integer multiples and translations along a marked vector both cause overcounting.
kind: counting
field: Incidence geometry
status: proved
checked: CHECKED the primitive lift, cone average and large-prime tail argument, finite example not rerun
source: https://hexagonmath.org/2612.05835v1 Thm 2, §§4–6 pp. 5–7
found: 2026-12-22
---

## Statement

PROVED. Let $K=-K\subset\mathbb R^3$ be a compact convex body with interior and $\Lambda$ a full lattice. Use lattice coordinates. Let $P_K$ be all projective points of primitive vectors in $K$. For such $p$,
$$\deg[p]=\tfrac12\#\{q\in\Lambda\cap(K\setminus(K-p)):\gcd(p\times q)=1\}.$$
Here degree counts spanned lines. Set $g(u)=\mathrm{vol}(K\cap(K-u))/\mathrm{vol}(K)$. As the least scale at which three independent lattice vectors lie in the dilate tends to zero, uniformly for varying shapes and lattices,
$$\max_{P_K}\deg/|P_K|=\frac{\zeta(3)}{\zeta(2)}(1-\min_{\partial K}g)+o(1)\ge\frac{11\zeta(3)}{16\zeta(2)}-o(1).$$

## Why it works

In $\Lambda/\mathbb Zp$ the gcd condition is primitivity. If a lift $q$ of a multiple $d$ occurs, choose $|j|\le d-1$ so $(q+jp)/d$ is integral. Symmetry and convexity keep it inside. Each oriented primitive class has one last lift. This proves the exact identity.

In reduced coordinates sandwich the body between constant multiples of a box with widths $A\ge B\ge C\to\infty$. Fixed primes exclude fraction $\ell^{-2}$ for the cap, $\ell^{-3}$ for ordinary primitivity. For a lower bound choose near-minimizing $p$ with $p_3\ne0$. Primes above $C$ fix the other residues from $q_3$. Above $B$, the minor $p_2q_3-p_3q_2$ either vanishes (cost $O(AC)$) or has at most two such prime factors, each restricting $q_1$. Smaller tail primes cost $O(ABC/T)$ above threshold $T$ up to $B$.

For uniform $x,y\in K$, splitting by the largest gauge norm among $x,y,x-y$ gives the cone average of $g$ as $2\Pr(x-y\in K)/3$. Chord centering maximizes the probability at the ball. Its unit-shift overlap is two half-height caps, fraction $5/16$.

## Limits

The exact identity relies on a full symmetric convex lattice sample. The uniform asymptotic requires growth in three directions. The paper’s separate ball of squared radius 306 uses a parity lattice. I did not replay that enumeration.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No evident Yang–Mills use. For the strong Dirac conjecture this rules out an unbounded deficit from this entire growing family. Thin samples escape the hypothesis.
