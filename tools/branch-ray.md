---
name: A drifting branch ray forces infinite local mass
does: Turns bounded branching descriptions and a partial return into disjoint positive-mass translates in a compact cylinder.
use_when: A support language has long deterministic stretches but loss of mass prevents following a single atypical ray.
kind: rigidity
field: Symbolic dynamics and geodesic currents
status: proved
checked: Codex checked the finite-prefix bound, the order of the thresholds and a version with summable mass loss.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Baumslag-Solitar-free-one-relator-groups-are-hyperbolic-September-25-2026/paper.pdf §7.1–7.3, rays with two pasts, lag and forcing
found: 2026-12-28
---

## Statement

**PROVED in the tree setting. CHECKED formulation.** Let a nonzero translation-invariant Radon measure on oriented lines of a finite-rank free Cayley tree have support $\Omega$ with no eventually periodic forward ray. Suppose all support lines lift label-preservingly to each of a sequence of finite immersed core graphs with the following properties.

1. The starting state of each occurring ray is unique in each graph. After suppressing degree-two vertices, the finite graph type is fixed. The subdivided edges either have fixed labels or lengths tending to infinity with labels converging prefixwise in each direction.
2. All intervals of support lines lifted entirely into the fixed part have lengths bounded by $B$.

Then a finite nonempty set of infinite forward words admits two different incoming letters. There are at most $h\sum_{i=0}^B |{\cal A}|^i$ such words with $h$ divergent oriented edge types and oriented alphabet $\mathcal A$.

For one such ray $(r_i)$ assume a measure-preserving injective partial return on a conull invariant set. Write $U_{s,N}$ for the support cylinder traversing $[r_s,r_N]$ there. Assume for some fixed $n_0$ and each $s>n_0$, all sufficiently late $U_{s,N}$ lie in its domain and traverse $[r_{n_0},r_N]$. Suppose their images traverse $[r_a,r_{f(N)-D}]$ with $a,D$ fixed independently of $s$ and $f(N)-N\to+\infty$. These additional hypotheses are impossible.

## Why it works

**CHECKED.** Two incoming letters force a branch vertex at the unique initial state. Within $B$ letters the lift enters a divergent edge. Fixing the initial word and edge type along a subsequence determines the entire ray. If no infinite word branches, compactness gives one finite word length at which every block has a unique predecessor. The graph of those blocks has indegree one and outdegree at least one, hence consists of cycles, a contradiction.

**PROVED mechanism.** A transfer permuting the finitely many branch endpoints modulo translation has a return. After the final branching suffix, each suffix forces its past back to $n_0$. Compactness upgrades this to a finite cylinder for fixed $s$. The domain follows if there are only finitely many competing closed path sets meeting $r_s$ and the endpoint chooses just one. In the paper bounded lag along a subsequence would repeat $s_i^{-1}\Theta(s_i)$ for distinct subgroup points near the ray. Thus their quotient is fixed by the conjugation $\Theta$, giving a forbidden commuting pair of independent heights. Bounded increments force one sign of lag eventually, and the inverse handles negative drift.

**CHECKED.** Fix $s>\max(n_0,a)$ before choosing $N$. Then the return sends $U_{s,N}$ into $U_{s,N+1}$. Nested finite positive masses must be constant. Their intersection contains only lines with the full forward suffix. Translating by $r_j^{-1}$ for $j\ge s$ puts infinitely many equal positive masses through the identity with distinct positive endpoints, contradicting local finiteness. This still works if the image retains a fraction $1-\epsilon_N$ at step $N$ with $0\le\epsilon_N<1$ and $\sum\epsilon_N<\infty$, by the positive infinite product.

## Limits

A fixed fractional loss can allow mass to decay to zero. A finite graph with no uniform bound on the time spent in its fixed part does not give the finite list. Nonperiodicity is needed for disjointness.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** A coarse sequence of loop labels would have to force its backward history. Test a product process on two labels. Every future branches, even with perfect mixing, so this condition has no general probabilistic justification.
- **PROVED · Restricted HNN combination (2026-12-28), worked.** A stationary current from nonflaring would have exactly this forbidden positive-lag return.
