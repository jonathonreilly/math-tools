---
name: Uniform exposure of frozen permutation cycles
does: Bounds the relative second moment of a permanent split for any fixed entry ratio.
use_when: Weighted permutations have a uniform residual matching after some edges are frozen.
kind: comparison
field: Randomized arithmetic formulas
status: proved
checked: Codex checked the completion counting and derived the extension to any fixed number of classes
source: https://hexagonmath.org/2612.07592v2 §11.4, multiway lemma, and §12.1, balanced split lemma
found: 2026-12-26
---

## Statement

**PROVED** for two balanced classes at arbitrary $B\ge1$. **CHECKED** extension. Let $x$ be $n\times n$ with entries in $[1,B]$. Choose independent uniform ordered partitions of rows and columns of the same prescribed positive sizes $n_1,\ldots,n_b$ summing to $n$, $b\ge2$. Set $Q=n!/\prod n_i!$, $P=\operatorname{per}(x)$ and $Y=Q\prod_i\operatorname{per}(x[R_i,C_i])$. Then $\mathbb E Y=P$ and for $d=\lceil(b-1)B^2\rceil$,
$$\mathbb E Y^2/P^2\le (2B)^d+(n+d)^d e^{-n/(8B)}.$$
This is bounded independently of $n$ for fixed $b,B$.

## Why it works

**CHECKED.** Each permutation survives with probability $1/Q$. For the second moment contract pairs of a first product-weighted permutation. The ratio is the expected number of ordered partitions of those vertices of the given sizes preserved by a second independent weighted permutation. Freeze each second edge with probability $1-1/x_e$. Joint weight with a specified frozen set is proportional to $\prod_{e\text{ frozen}}(x_e-1)$, so the remaining bijection is uniform.

The frozen graph has $C$ cycles and paths including singletons. After assigning cycles to parts in at most $b^C$ ways, an assignment of the paths with counts $j_i$ survives with probability $\prod j_i!/(\sum j_i)!$. This is also the chance that a random ordering places the groups consecutively in order. Those ordering events are disjoint because cumulative path sizes determine the cuts. The conditional expected count is therefore at most $b^C$.

Use independent uniform edge marks. The frozen edges lie in the initial segment of marks at most $1-1/B$. Its omitted count $M\sim\mathrm{Bin}(n,1/B)$ is independent of the order. With $j$ rows left, only one image can close a cycle and swapping images bounds its conditional chance by $B^2/j$. Iterate to bound the conditional moment by $\prod_{i=1}^d(n+i)/(M+i)$. Split at $M=n/(2B)$ and use the binomial lower-tail bound.

## Limits

**ARGUED.** The paper's earlier multiway bound can be sharper close to one. This extension deteriorates rapidly as $B$ or $b$ grows. The randomized guarantee is pointwise in the input. I did not check the hafnian or one-division extensions.

## Tried on

- **Yang–Mills (2026-12-26), failed for raw Wilson factors.** A single plaquette has maximum-to-minimum ratio $e^{2\beta}$. Even ignoring the lack of a uniform residual permutation, the displayed estimate diverges. Test only after integrating the short scales. A bounded ratio alone also holds in abelian examples.
