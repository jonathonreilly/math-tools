---
name: Common centers for quadratic length rules
does: Force sparse reachable lengths for finitely many independently composable operations preserving a quadratic invariant.
use_when: A recursive construction must maintain a norm identity for every independent choice of inputs.
kind: rigidity
field: Combinatorial constructions
status: proved
checked: CHECKED by hand the minimal affine image argument and the product-counting induction. No formal replay.
source: https://hexagonmath.org/2612.09452v1 Thm 7.2, pp. 52–54
found: 2026-12-29
---

## Statement

PROVED. There are finitely many states \(s\), seeds and finite-arity rules. In state \(s\), objects have \(x\in\mathbb R^{d_s}\) and length \(n=h_s(x)\in\mathbb Z_{\ge0}\) with \(h_s\) a fixed quadratic polynomial bounded below on the whole space. Each rule accepts every independent tuple from its specified states, returning a specified state with vector \(F(x_1,\ldots,x_j)\) and length \(T(n_1,\ldots,n_j)\), both separately affine. Require the identity on every finite derivation. Then for each \(\epsilon>0\) only \(O_\epsilon(X^\epsilon)\) different lengths up to \(X\) occur. Even sums of any fixed number have zero density.

## Why it works

PROVED. Substitute representatives for bounded states. Expand each length map around the state minima. Each coefficient is nonnegative by setting other deviations to zero and taking its variables to infinity. Split off minimum inputs, constants and unused variables. On the remaining positive integer deviations each used slope is uniformly positive.

CHECKED. Freeze all but one input to get directed affine maps. In a strongly connected component take a loop \(P\) minimizing the affine dimension of its reachable image \(Y\) at one state. For every loop \(Q\), \(G=PQ\) maps \(Y\) into itself and bijects its affine hull by minimality applied to \(PQP\). Pullback hence bijects the finite-dimensional space of degree at most two polynomials vanishing on \(Y\). Their common real zero set is invariant in both directions, and the length identity extends there. Its finite infimum of \(h_s\) is fixed by the increasing affine length map of \(G\). Taking \(Q=1\) then canceling \(P\) gives one center fixed by all loops. Transport along paths is independent by an injective return path.

After centering, each internal input divides the output as a linear factor by independent variation. Thus the centered output is their product times an external coefficient. Normalize absolute nonzero deviations by the smallest at each state. Remaining factors are at least one by choosing minimizing internal inputs. They grow at least linearly in the largest used external length up to an additive constant, by fixing internal inputs above center. Induction over components makes the distinct factors subpolynomial in count. Their products have count at most \(X^\epsilon\prod_{d>1}(1-d^{-\epsilon})^{-1}\), over distinct factors. Dyadic summation gives convergence and local finiteness separates them from one.

## Limits

An unbounded equality constraint between inputs breaks independent variation. A vector-dependent length rule also escapes. Subpolynomial growth allows infinitely many lengths.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Lattice blocking uses equal-scale inputs. Even a sparse sequence of admissible sizes could suffice for a subsequence criterion.
- Hadamard conjecture (2026-12-29) — PROVED obstruction to covering all lengths by these complementary-word rules and a fixed number of sums.
