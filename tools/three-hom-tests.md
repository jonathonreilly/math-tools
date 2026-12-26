---
name: Extracting one representation with three Hom tests
does: Isolates a chosen quotient block as an alternating sum without a global lifted projector.
use_when: An equivariant endomorphism algebra is known only modulo an ideal and taking invariants first loses character data.
kind: algebraic
field: Equivariant coherent sheaves
status: proved
checked: Reader checked the image in the Hom sequence by extending off a summand and the specialization argument. The global truncated algebra and Euler functional were not rebuilt.
source: §6, right ideal https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/build/source/sections/06-euler.tex#L671-L704) | §6, product generators https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/build/source/sections/06-euler.tex#L742-L796) | §6, character extraction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/build/source/sections/06-euler.tex#L909-L1027)
found: 2026-12-26
---

## Statement

PROVED · The paper uses the following fiber calculation. CHECKED · Let a finite group \(J\) act compatibly on a finite-dimensional commutative local algebra \(A\) over a field and finite modules \(T_i\), \(1\le i\le m\). Put \(T=\bigoplus T_i\), and let \(E=\operatorname{End}_A(T)\twoheadrightarrow B\) be an equivariant algebra quotient. Denote the summand projectors by \(e_i\), images by bars, and fix invariant idempotents \(u\in\bar e_f B\bar e_f,\ p'\in e_jEe_j\). Put \(F=T_f,\ Q=p'T_j\) and
\[
I_i=\{a:T_i\to F\text{ linear over }A\mid u\bar a=0\}.
\]
Use an equivariant evaluation \(Y\to F\) with \(Y\) a sum of copies of the \(T_i\), columns generating each \(I_i\) as an \(A\)-module. Take the actual kernel \(Z\). Then in the representation ring
\[
[\operatorname{Hom}_A(Q,F)]-[\operatorname{Hom}_A(Q,Y)]
+[\operatorname{Hom}_A(Q,Z)]=[uB\bar p'] .
\]
Here Hom has the full conjugation action. One may use \(T_i\otimes I_i\) over the ground field for equivariant evaluation.

## Why it works

CHECKED · Postcompose with the evaluation. The resulting maps land in the kernel of \(a\mapsto u\bar a\) on the \(Q\)-corner since the ideal is closed under precomposition. Extend any kernel element by zero on the complement of \(Q\) in \(T_j\). Express it in the generating columns and restrict back. Thus the image equals that kernel. Surjectivity onto the corner follows by lifting a representative and multiplying by the two summand projectors and \(p'\). Left exactness gives the alternating identity. Neither projectivity of \(Q\) nor surjectivity onto \(F\) is needed.

PROVED · For a product thickening \(C=A[[t_1,\ldots,t_d]]\) with residue field that of \(A\), a free surjection to \(I_i\otimes_A C\) can be made constant. Lift a minimal constant generating list, complete the independent residues to a basis and eliminate extra columns. The kernel then specializes exactly. The basis change need not preserve the action. Use the original action and a stable parameter ideal for characters.

## Limits

ARGUED · A nonflat family can gain kernel upon specialization. The paper uses tame invariants and nilpotent kernels to lift the testing projectors on fibers. It separately proves that the chosen corner is the trivial line at only one index.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct bound. Even an exact representation-ring cancellation need not survive Boltzmann weighting. Compare the transfer energies on the three terms before trying a trace identity.
