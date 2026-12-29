---
name: Packing comparisons into one strictly cheaper tensor word
does: Combine heterogeneous strict savings by filling every time slot with the same prescribed multiset of calls.
use_when: No one program saves every resource, but a nonnegative mixture of exact tensor programs might.
kind: comparison
field: Arithmetic complexity
status: proved
checked: CHECKED by Codex by a deterministic scheduling alternative and the reverse direct-sum count. No global price exists under the full laws.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §4, packing comparisons, separation and price laws.
found: 2026-12-26
---

## Statement

PROVED · Fix finitely many nonmonomial invertible complex matrices \(A_i\) of widths \(q_i\). A comparison implements a tensor target of width \(Q\), factors from these types or invertible monomials, on exactly \(Q\) wires by embedded forward calls and monomials. If the target has \(n_i\) factors of type \(i\) and the word uses \(g_i\) calls, put \(\Delta_i=n_iQ/q_i-g_i\). If a finite nonnegative real combination of these vectors is strictly positive in **every** coordinate, then some block diagonal nonmonomial \(J\) of width \(w\) has an exact word for \(J^{\otimes b}\) on \(w^b\) wires using fewer than \(bw^{b-1}\) calls to \(J\) and otherwise only monomials.

## Why it works

PROVED · Discard all-monomial targets, replace monomial factors by equal-width identities by adjusting the word, and pad with width-one identities to common arity \(b\ge2\). For each type take an identity word of positive length \(h_i\) by [forward generation](forward-word.md). Use \(H=\operatorname{lcm}_i h_i\). Build \(J\) with \(k_i=\rho_i w\) copies per type and positive fixed rational proportions of all needed identity species. Choose enough singleton identities that \(\theta=\sum q_i\rho_i\) satisfies \(b\theta<(1-\theta)^b\). Take \(w\) through multiples ensuring all \(k_i\) are multiples of \(H\).

Every needed ordered pattern has \(c w^b\) sectors for a fixed \(c>0\). Replace the ordinary axis programs on \(H\lfloor\eta\lambda_r w^b/H\rfloor\) disjoint sectors for comparison \(r\) of weight \(\lambda_r\), with \(\eta>0\) small enough for every pattern. Loads become \(G_i=(b\rho_i-\xi_i)w^b+O(1)\) with \(\xi_i>0\), each divisible by \(H\). Set \(T=\lfloor(b-\epsilon)w^{b-1}\rfloor\) with \(0<\epsilon<\min_i \xi_i/\rho_i\) and \(\epsilon<b\). For maximum program length \(L\) in calls, \(F=T-L+1\) possible starts give \(G_i/F\le k_i-\Omega(w)\).

CHECKED · The paper uses independent random starts and an exponential tail. Deterministically, group programs by their ordered type strings. There are constantly many since \(L\) is fixed. For \(m\) copies of a string, spread starts cyclically over \(1,\ldots,F\). At any slot each occurrence in the string contributes at most \(\lceil m/F\rceil\). Summing costs \(G_i/F+O(1)\), below capacity.

For each type \(D_i=k_iT-G_i=\Omega(w^b)\) vacancies remain. Cycle through \(D_i/h_i>k_i\) dummy groups in chronological vacancy order. Each group gets exactly \(h_i\) distinct times, even if a slot has \(k_i\) vacancies. The groups fit since \(\sum_i q_iD_i/h_i\le\theta wT<((1-\theta)w)^b\). Run identity words there. Each full slot is now one gathered and scattered \(J\), with the intervening monomials on disjoint program supports.

## Limits

Without strict simultaneous improvement one cannot absorb the scheduling overhead by this proof. The following is a **contradiction hypothesis** used in the companion entries. If no finite saving existed anywhere, separation on finite comparison sets followed by compactness would give nonnegative prices on all complex invertibles. Normalize the unit shear to one. Elimination bounds each type from above, and realizing a shear tensored with an identity using that type bounds it away from zero. The prices vanish on monomials, are invariant under monomial factors, and satisfy
\[
 p(AB)\le p(A)+p(B),\quad p(A\oplus B)=p(A)+p(B),\quad
 p(A\otimes B)=|B|p(A)+|A|p(B)
\]
where bars mean width. For the reverse sum inequality pair two copies of \(A^{\otimes |A|}\otimes B^{\otimes |B|}\) in opposite axis orders. Each stage has exactly the product width in calls, hence pairs into \(A\oplus B\) without leftovers. Symmetrize over inverse and transpose after proving the laws. Section 8 rules out this full price system. None of these conditional prices is an established measure of circuit complexity.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Independent disjoint supports and exact identity programs would have to survive the gauge constraints. Free diagonal operations already change a partition function.
- Tensor complexity (2026-12-26) · ARGUED, untested on a restricted class. Before separating costs check closure under the required block sums and embedding of identity words.
