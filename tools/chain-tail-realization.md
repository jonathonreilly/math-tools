---
name: Realizing signed weights by chains and tails
does: Construct isolated weighted homogeneous germs that realize prescribed signed differences of weights without introducing quadratic monomials.
use_when: A spectral identity needs specified rational weights, but a single weight need not define an isolated pure power.
kind: construction
field: Singularity theory
status: proved
checked: CHECKED by Codex by hand for termination, isolation, cancellation and the character split. Lean 4.37.1 kernel verified five finite arithmetic claims for the explicit witness.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ambiently-homeomorphic-isolated-hypersurfaces-of-multiplicities-two-and-three-September-24-2026/paper.pdf §3, chain lemma, seed proposition and Appendix A
found: 2026-12-22
---

## Statement

**PROVED.** Let $D$ be odd and positive. Given finitely many signed integral multiplicities of $c/D$, $0<c<D/2$ integral, realize them as the second minus first weight list of two sums of disjoint isolated chains, allowing empty sides or adding a common cube. All chains have weighted degree one and ordinary order at least three. If an equal-dimensional pair of orders two and three is desired, balance a positive excess on side two by squares on side one and add common cubes. Preserving spectrum requires extra conditions.

In the paper take $d=3^{11}$, $D=3d$, $0<b<d/2$, $3\nmid b$. Suppose integers $e_b$ have $E=\sum e_b>0$ and
$$\prod_b ((d-b)/b)^{e_b}=\prod_b\left(\frac{(2d+b)(2d-b)}{(3d-b)(d+b)}\right)^{e_b}=1.$$
Use numerators $(3b,b,d-b,d+b)$ with counts $2e_b(1,-1,1,1)$, then $4E$ squares on side one and two cubes on both. The spectra agree as multisets modulo 2.

## Why it works

Divide **the same** $D$ repeatedly by $c_i$ starting at $c$. Put $a_i=\lfloor D/c_i\rfloor$, $c_{i+1}=D-a_ic_i$. Use $x_i^{a_i}x_{i+1}$ until the zero remainder, then $x_i^{a_i}$. Put the tail without the first term on the opposite side. Remainders strictly decrease and the last exponent divides odd $D$ and exceeds two. At a putative nonzero critical point the first nonzero variable forces its successor zero, whose derivative then cannot vanish. A last nonzero variable alone fails directly.

**CHECKED.** Evaluate the CITED weighted spectrum product $\prod_w(t^w-t)/(1-t^w)$ at $t^u=e^{\pi iku}$ by limits. At even $k=2m$ each factor is $-1$ or $(1-w)/w$ if $mw$ is integral. The two denominator classes then use the first product and the quotient of the second by the first. At odd $k$ prime to 3 the factors are $i\cot(\pi k w/2)$. Writing $C(w)$ for this cotangent without $i$, the triple-angle formula gives $C(b/d)C((d-b)/D)C((d+b)/D)=C(b/D)$. Equal dimension handles $i$. At odd multiples of 3 the common cube kills both **whole** spectrum polynomials. Fourier inversion finishes.

## Limits

This controls a signed list and spectral residues. The paper separately uses CITED real-form and integral monodromy results, [tensor squares](equivariant-tensor-square.md) and [determinant cancellation](reverser-determinants.md). Spectral equality by itself does not give an ambient homeomorphism. **CHECKED** by the Lean kernel for the alternative explicit witness, log with [generated proof](../work/openai/b30/Balance.lean) and [generator](../work/openai/b00/verify_relation.py). The appendix's rank calculation was not replayed. The 849 rows use one sign and magnitude each. The kernel checks admissible $b$, six factorizations per row, positive signed sum, the carry bound, and equality of two pairs of packed natural numbers. Each factor list has at most 20 entries. An entry $j$ contributes $2^{512(j-1)}$ and denotes the same positive dictionary value wherever used. There are at most 40 entries per side per row. Since $40\sum|e_b|<2^{512}$, uniqueness of radix expansion gives equal total multiplicities at every position on each side. Multiplying the corresponding dictionary values gives the two rational identities after clearing denominators, even without primality. This last decoding argument is by hand. The five kernel declarations use no axioms. No geometric implication is formalized here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct application. Topology-preserving stabilization does not preserve a Wilson transfer operator.
- ARGUED (2026-12-22) · Untested. For low-dimensional variants of the Zariski multiplicity problem, count variables after cancelling tails. Exceeding the prescribed dimension kills this construction immediately.
