---
name: Making two binary tests nonzero at every selected address
does: Force two separately nonzero multilinear polynomials to give one simultaneously using addressed difference operators.
use_when: Local gadgets have controlled constant and first differences but complicated higher terms.
kind: construction
field: Combinatorics of arithmetic twists
status: proved
checked: CHECKED by Codex for the parity count, the path and cycle matrices, and the shared-variable obstruction. Prime realization was not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Goldfelds-analytic-density-conjecture-and-the-2-converse-for-elliptic-curves-October-7-2026/paper.pdf (§6, network expansion, two address programs and address lemma) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Goldfelds-analytic-density-conjecture-and-the-2-converse-for-elliptic-curves-October-7-2026/build/sections/07-prime-graphs.tex#L339-L681
found: 2026-12-26
---

## Statement

**PROVED** In the algebraic part of the address lemma take a finite set of addresses with two nonzero multilinear polynomials \(P_x,R_x\) over \(\mathbb F_2\) at each, using a common variable list at that address. Let \(\Delta_z f=f|_{z=1}+f|_{z=0}\). Assume copies of the following operations can be chosen independently and composed. They act simultaneously on both polynomials at every address by sums of products of these commuting differences. Degree counts differences, with \(O_j\) denoting terms of degree at least \(j\). For any target \((x,z)\) require

- an operation \(\Delta_z+O_2\) there and \(1+O_1\) elsewhere,
- a binary choice between operations both \(1+O_1\) everywhere, whose sum is \(\Delta_z+O_2\) at the target and \(O_2\) elsewhere.

Then a finite composition makes all the resulting values one at fixed baseline inputs. A variable invisible to a factor differentiates it to zero. The paper realizes this on the nonzero points of a binary cube by auxiliary vertices absent at its origin.

## Why it works

Multiply the highest homogeneous components at each address in the **ordinary** polynomial ring. Select a monomial with coefficient one. For each exponent two use one operation of the first kind, for each exponent one a fresh binary choice. Sum the product of all final values over the choices modulo two. Each first operation consumes at least two degrees at its target. Each choice must consume at least one somewhere or it cancels. These lower bounds sum to the entire available degree. Therefore no higher terms survive. Summing each choice leaves its specified difference at its target in exactly one factor. Allocations between the two factors give the coefficient of the chosen monomial, hence one at every address.

**CHECKED** To recognize the gadgets, use a basis of linear forms all taking value one at the target. Retain their active indices. In the grounded matrix use a block \(\left(\begin{smallmatrix}0&T\\T^t&B\end{smallmatrix}\right)\). Taking \(T=I+\text{cycle}\) and \(B\) with one diagonal 1 gives nullity one on the full set by summing the lower equation, zero on any proper subset. Taking \(T=I+\text{lower shift}\) and toggling the final diagonal of \(B\) changes the first inverse diagonal by \(((T^{-1})_{b1})^2\), one exactly on an unbroken path of all \(b\) indices. A forest expansion reads the constant and first differences from the determinant and adjugate.

## Limits

This does not give an ordinary common assignment of the original variables. For \(P=z,\ R=1+z\) there is none, whereas differentiating both works. Reducing \(z^2\) to \(z\) in the top product loses that option. Separate parameters, disjoint internal sites and the specified action at other addresses matter. The number of addresses can be exponential.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. Even with binary center labels there is no demonstrated reduction to these forest differences. Check whether a cycle has zero coefficient. Ordinary nonzero Wilson loop contributions would defeat the proposed rule.
