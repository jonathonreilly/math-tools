---
name: Dobrushin comparison on gauge orbits of stars
does: Converts a one-link Lipschitz influence bound to a column contraction on the star orbits of one sublattice.
use_when: Each elementary interaction has two opposite free gauge rotations, and summing all individual neighbors loses too much.
kind: decay-and-gaps
field: Statistical mechanics and lattice gauge theory
status: proved
checked: CHECKED the finite column sum via a transposed linear system and the cancelling-staple obstruction. The paper’s large-rank certificates were not run.
source: https://airr.science/papers/ARR-2026-4283ZV4YM08GERT5/ · Lemma 3.2 and Theorem 3.3, pp. 4–5
found: 2027-01-01
---

## Statement

**PROVED.** On even periodic nearest-neighbor grids in $d\ge3$ with periods at least four, use Wilson weight $\exp((\beta/N)\sum_p\operatorname{ReTr}U_p)$ for $SU(N),SO(N)$ or $Sp(N/2)$ in unitary matrices, $\beta>0$. Suppose a single changed plaquette neighbor of a link changes that link's conditional law in Frobenius $W_1$ by at most $c$ times the neighbor displacement, uniformly. Orient stars out from the even sublattice. Use the sum of link distances minimized over common left multiplication on each star. For $0\le c<(\sqrt{4d^2-8d+5}-(2d-3))/(4(d-1))$, the sum of induced distances of all other conditional star laws, in the corresponding $W_1$, is at most the changed star distance times
$$
 \lambda=\frac{2(d-1)c(1+c)}{1-2(d-2)c-2(d-1)c^2}<1 .
$$

## Why it works

**PROVED.** For each changed link deal separately with each of $2(d-1)$ opposite stars on incident squares. Fix one of the two affected receiving links to the identity by gauge rotation. The other is the only direct recipient. The remaining graph has a singleton and $d-1$ pairs, with edges between parts. Conditional comparison sums influence paths with resolvent $(I-cA)^{-1}$, $A$ this adjacency matrix. **CHECKED.** Solve $(I-cA)z=\mathbf 1$. If $a$ is the singleton value and $b$ the common value in the pairs, $a=1+2(d-1)cb$ and $b=1+ca+2(d-2)cb$. The recipient is in a pair. By symmetry its column sum is $b$, giving $\lambda=2(d-1)cb$.

## Limits

**CHECKED.** The bound uses the worst outside configuration. It can hold for a quotient observable even when the raw link comparison does not contract as a system. A failure of the sufficient condition rules out no physical gap.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Failed for the weak side.** In four-dimensional $SU(2)$ choose six staples cancelling in three opposite pairs. Perturb one through a neighboring link. In unit quaternion coordinates the conditional law at cancellation is uniform on $S^3$. The variance of each coordinate is $1/4$. Testing the derivative with $\sqrt2$ times the moving coordinate and using the Frobenius displacement gives $c\ge\beta/4$. Thus the test requires $\beta<(\sqrt{37}-5)/3$, below the existing strong endpoint.
