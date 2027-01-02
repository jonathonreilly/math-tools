---
name: Central absorption modulo Cuntz-null sequences
does: Convert tracial matrix tests to a single central Jiang–Su embedding and lift it back with controlled defect.
use_when: Order-zero maps leave small complements that need not converge to zero in norm.
kind: local-to-global
field: Operator algebras
status: proved
checked: Codex checked tail compatibility, the split defect and the diagonal ideal argument by hand. External lifting and comparison theorems not replayed.
source: https://arxiv.org/pdf/2612.37407v1 §3, (3.1), Lemmas 3.5 and 3.15–20, Propositions 3.21–22, PDF pp. 14–15 and 20–23
found: 2026-12-29
---

## Statement

PROVED · For simple separable unital infinite-dimensional stably finite \(C^*\)-algebra \(A\) write \(A_\infty=\ell^\infty(A)/c_0(A)\), with \(A\) embedded by constants. Write \(b\precsim a\) for Cuntz subequivalence of positives, meaning norm approximation of \(b\) by \(v^*av\) in the stabilization. Put \(J=\{z:z^*z\precsim a\text{ in }A_\infty\text{ for every }0\ne a\in A_+\}\).

There is a unital embedding of the Jiang–Su algebra \(\mathcal Z\) into \((A_\infty/J)\cap A'\) iff for every \(n\ge1\), \(0\ne a\in A_+\), finite \(F\subset A\) and \(\varepsilon>0\) there exists a completely positive contractive map \(\phi:M_n\to A\) preserving orthogonality of positives with
\(1-\phi(1)\precsim a\) and \(\|[\phi(x),b]\|<\varepsilon\) for \(\|x\|\le1,\ b\in F\). The commutant uses the image of \(A\).

## Why it works

PROVED · Choose norm-one positives \(c_m\) eventually below every nonzero positive in Cuntz order, by taking common lower elements for increasingly many half-cutdowns of a dense positive unit-sphere list. Use defects below \(c_m\) for maps out of \(M_{2^m}\) on increasing dense tests to tolerance \(1/m\). Restrict the \(m\)-th map to \(M_{2^r}\otimes1\) for \(m\ge r\), padding earlier coordinates by zero. CHECKED · Two neighboring restrictions agree after finitely many indices. Their common unit defect vanishes modulo \(J\), so they give compatible unital order-zero maps, hence homomorphisms. CITED · The resulting dyadic UHF algebra contains \(\mathcal Z\).

CITED · The σ-ideal lifting result gives a central order-zero lift \(\eta\) with \(h=1-\eta(1)\in J\). PROVED · Split two nonzero orthogonal \(a_0,a_1\) inside the hereditary algebra of \(a\). Take the tracial test in \(A\otimes\mathcal Z\) with defect below \(a_0\otimes1\) (CITED · absorption). Compose with \(b\otimes z\mapsto b\eta(z)\). CHECKED · The new defect is the sum of \(h\) and the transported defect, dominated up to comparison by \(a_1\oplus (1-h)a_0\precsim a\). Lift the matrix map to coordinate order-zero maps. A late coordinate defect \(d\) satisfies \((d-\delta)_+\precsim a\). CITED · Rescale the order-zero map by functional calculus to change the defect to \((d-\delta)_+/(1-\delta)\), costing at most \(2\delta\|b\|\) in each commutator.

## Limits

The σ-ideal property is used in Lemma 3.15. CHECKED · For a separable subalgebra take a quasicentral approximate unit for its intersection with \(J\). Diagonalize contractive positive lifts to enforce the first \(m\) commutations and unit tests to \(1/m\), also requiring the \(1/m\)-cutdown to be below \(c_m\) on that tail. The last condition holds eventually for each fixed lift by sequence comparison. For any fixed nonzero \(a\) and fixed positive cut, late cutdowns are then below \(a\). Bounded witnesses follow by first targeting a fixed nonzero cutdown of \(a\), which bounds the implementing norms after multiplying by its spectral cutoff. This keeps the diagonal element in \(J\). No conclusion of norm absorption follows from the tracial criterion here.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — The quotient may erase precisely the rare states needed in an unnormalized transfer trace. Reject trace estimates that discard a rank-one excited projection when the ambient dimension diverges. No direct use seen.
