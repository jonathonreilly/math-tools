---
name: Positive polymer expansion with ordered deletion ratios
does: Certify matrix invertibility and expand a signed gas into positive terms at activities of order inverse neighbourhood size.
use_when: Compatible connected weights commute but their enlarged supports overlap and incompatible weights need not commute.
kind: construction
field: Statistical mechanics
status: proved
checked: CHECKED by Codex (deriving a rooted-tree bound, checking the ordered telescoping and recombining the negative scalar gas). The earlier paper is cited through the existing entry.
source: https://hexagonmath.org/2612.07494v1 §4 and Appendix B. Earlier expansion https://hexagonmath.org/pdf/2612.04110v1 Theorem 5.1, via the prior library entry
found: 2026-12-27
---

## Statement

PROVED mechanism in 2612.07494, Appendix B. Let a finite simple graph have closed neighbourhood sizes at most $D\ge1$. A polymer $C$ is a nonempty connected vertex set. Compatibility means disjoint and nonadjacent. Use fixed Hermitian matrices $w_C$ on one finite-dimensional space, commuting for compatible pairs. Let $Z_A$ sum the products over compatible families inside $A$, including the empty product $I$. Fix $0<r<1$. It suffices that, for every vertex $x$,
$$
\sum_{C\ni x}\|w_C\|r^{1-|N[C]|}\le 1-r .
$$
Here $N[C]$ is the closed neighbourhood. Then $Z_A\succeq r^{|A|}I$ and, for $x\in A$, $A'=A\setminus\{x\}$,
$$
\|Z_A Z_{A'}^{-1}-I\|\le1-r,\qquad \|Z_{A'}Z_A^{-1}\|\le r^{-1}.
$$

CHECKED stronger degree test. If $\|w_C\|\le u^{|C|}$, $u\ge0$, it suffices to take
$$
u\le (1-r)r^{2D-2}.
$$
For $D>1$ choose $r=(2D-2)/(2D-1)$, giving a threshold asymptotic to $1/(2eD)$. For $D=1$ one may take $r=1/2$. The paper uses $r=D/(D+1)$ and $u\le(1-r)r^D/\max(4,(D-1)^2)$.

CITED precursor, 2612.04110, Theorem 5.1 via the earlier library entry. CHECKED extended range here. Let $z_A$ be the same gas with scalar activities $-u^{|C|}$. Under the degree test, $z_A>0$ and
$$Z_A=\sum_{F}z_{A\setminus N[F]}\prod_{C\in F}(w_C+u^{|C|}I),$$
with $N[F]$ the closed neighbourhood of the union and $F$ compatible in $A$. All terms are positive semidefinite. This includes the earlier entry's regime $u=10^{-12}/D$, $\|w_C\|\le u^{|C|}/2$.

## Why it works

PROVED. Separate families according to the polymer containing $x$, if any.
$$
Z_A=Z_{A'}+\sum_{C\subseteq A,\ C\ni x}w_C Z_{A\setminus N[C]}.
$$
Multiply on the **right** by $Z_{A'}^{-1}$. Along an increasing one-site chain $B_0=A\setminus N[C],\ldots,B_k=A'$, the product in order of $Z_{B_i}Z_{B_{i+1}}^{-1}$ telescopes. Smaller-set induction costs $r^{-k}$ with $k\le |N[C]|-1$. The first bound follows, then the second by the inverse norm estimate. Scaling all weights continuously from zero to full strength preserves Hermiticity and invertibility. Iterating the inverse ratios supplies the lower eigenvalue bound.

CHECKED counting improvement. Root at $x$, order the neighbours at each vertex and choose one deterministic spanning tree of each connected set. Encode children by the slots of the edges from their parent among $D-1$ possibilities. The root and slot tree reconstruct the set by following edges. Including abstract trees with collisions only enlarges the sum. Since $|N[C]|\le D|C|$, the left side of the local test is bounded by $r$ times the sum of tree weights with a factor $v=u r^{-D}$ per node. The height-truncated sums start at zero for no allowed nodes and iterate $h\mapsto v(1+h)^{D-1}$. The value $(1-r)/r$ is a supersolution exactly under the displayed degree test. This proves the claimed bound even before pruning collisions. Apply the argument also to $z$ and expand $w_C=(w_C+u^{|C|}I)-u^{|C|}I$. Summing the negative choices off the selected family gives the positive expansion.

PROVED application in §4. For commuting Hermitian interactions $H=\sum_X h_X$ on finite spins let $g_0=\max_i\sum_{X\ni i}\|h_X\|$, joining sites in a common term. Take $\rho\propto e^{-\beta H}$, $\beta\ge0$. Let $E_i$ reset site $i$ to normalized identity and $\mathcal D_{p_i}=(1-p_i)\mathrm{id}+p_iE_i$, $0\le p_i<1$. The simultaneous inverse image of $\rho$ is positive of trace one if the degree test holds for $u=e^{2\beta g_0}\max_i p_i$. Indeed the inverse equals $\rho^{1/2} Z_V\rho^{1/2}/\prod_i(1-p_i)$ for $w_C=(\prod_{i\in C}(-p_i))\rho^{-1/2}E_C(\rho)\rho^{-1/2}$, $E_C=\prod_{i\in C}E_i$. The terms missing $C$ cancel. The terms touching $C$ cost at most $e^{2\beta g_0|C|}$. For compatible $C,D'$ each touching Hamiltonian misses the other set and the two commute. Pulling outside factors through the reset on both sides gives component factorization in either order, even with overlapping enlarged supports. The threshold substitution is the hand improvement above.

## Limits

CHECKED. The ratio can be non-Hermitian and cannot be reordered arbitrarily. The eigenvalue floor still depends on volume. The thermal application loses exponentially in $\beta g_0$. The generalized counting bound does not change any separate estimates used to produce small weights in the earlier entry.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, open after blocking. Try the sitewise sum on connected corrections to a coarse positive reference measure at fixed physical block size, keeping the order of boundary operators. First test singleton and nearest-pair weights as the mesh shrinks. If their subtotal already exceeds the budget for every $r$, this sufficient criterion fails. Bare weak-coupling Wilson plaquettes have no such estimate here. Positivity alone leaves the noncontractible contributions to the trace ratio uncontrolled.
