---
name: Isolating a cofiber in a Serre operator
does: Convert an arbitrary map of smooth proper motives to a summand of one minus a Serre action after gluing.
use_when: An autoequivalence construction is available but the desired map need not be invertible.
kind: construction
field: Noncommutative motives
status: proved
checked: Codex checked adjoint orientations, the suspension sign and the two block eliminations
source: https://hexagonmath.org/2612.05877v1 §2, representing a map through isolating the given map
found: 2026-12-22
---

## Statement

PROVED. For a commutative ring $k$ take small idempotent-complete smooth proper $k$-linear stable categories $A,B$ (compact diagonal, perfect morphism modules). Write $U$ for the integral localizing motive, $S_X$ for Serre duality and $J_X=1-U(S_X)$. For any $f:U(B)\to U(A)$ choose an exact $k$-linear $F:B\to A$ inducing it. Write $g=-U(S_B F^L)$ with $F^L$ the left adjoint. There is a smooth proper $L$ with
\[
 \mathrm{cofib}(J_L)\simeq
 \mathrm{cofib}(f)\oplus\mathrm{cofib}(g)\oplus
 \mathrm{cofib}(J_A)\oplus\mathrm{cofib}(J_B).
\]

## Why it works

CITED. The mapping spectrum is $K(B^{op}\otimes_k A)$ by duality and the comparison of Hoyois, Scherotzke and Sibilla. Represent a difference of kernels by a direct sum with a suspension.

PROVED construction. Put $X=A\oplus B$, $D_C=1_C\oplus S_C[1]$, $P=\left(\begin{smallmatrix}D_A&F\\0&D_B\end{smallmatrix}\right)$. Glue two copies of $X$ with morphisms from the first to the second given by $\mathrm{Hom}_X(x,Py)$, reverse morphisms zero, and take the stable idempotent completion of the representables.

CHECKED. The right adjoints to the inclusions composed with $S_L$ equal $S_X$ composed with the left adjoints. With $s=U(S_X)$ this gives, after invertible upper triangular row operations, the matrix of $J_L$ with diagonal $J_X$ and off-diagonals $U(P),-sU(P^L)$. Both contributions of each $D_C$ equal $J_C$ since the shift induces minus one. Reorder to $(A_2,B_1,A_1,B_2)$, getting blocks $J,J,J,J+H$ with $J=J_X$ and $H$ off-diagonal $(f,g)$. Subtract the first block row and column from the second to isolate $J,H$.

## Limits

This isolates a summand in a cofiber. Realizing a smooth proper motive containing it takes the paper's further periodic construction. I did not check that gluing theorem or the conjectural counterexamples in full.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct use. The row operations are invertible with no order or positivity guarantee for a transfer spectrum.
