---
name: A logarithmic budget for transitive alternating sections
does: Bounds how many simple quotients a subgroup chain can lose while retaining transitivity at one point.
use_when: A permutation recursion can shed symmetry without shrinking its current orbit.
kind: algebraic
field: Finite permutation groups
status: proved
checked: Reader checked the block and normal-subgroup splits and the primitive-case arithmetic. Classification inputs and the isomorphism algorithm were not replayed.
source: Transitive chains theorem https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000178-graph-isomorphism-n-log-n/tex/chains.tex#L5-L94 | Classification inputs https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000178-graph-isomorphism-n-log-n/tex/prelim.tex#L36-L54 | Progress measure https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000178-graph-isomorphism-n-log-n/tex/relation.tex#L92-L134
found: 2026-12-22
---

## Statement

PROVED · In a finite permutation group \(G\) with \(p\) in an orbit of size at most \(n\ge2\), consider chains \(G\ge H_1\ge N_1\ge H_2\ge N_2\ge\cdots\). Each \(N_i\triangleleft H_i\) has quotient \(A_5\). For \(O_i=p^{H_i}\) require \(N_i\) transitive on \(O_i\) and the pointwise kernel of \(H_i\) there contained in \(N_i\). The maximum length \(\lambda(G,p)\) is at most \(2\log_2 n-1\). The orbits may shrink between pairs.

## Why it works

CHECKED · Let \(\ell\) omit the orbit tests. For a block \(B\ni p\),
\(\lambda(G,p)\le\lambda(G,B)+\lambda(G_B,p)\), using the block action first. For one pair the quotient map sends \(H_p\) onto \(A_5\). If the kernel of the action on blocks meeting \(O\) dies in the quotient, charge the pair to blocks. Otherwise this kernel surjects. Its pointwise kernels on the individual block intersections are conjugate, normal in it, and have intersection killed by the quotient. They cannot all surject, since the iterated commutator would still surject onto the perfect group and lie in their intersection. The same two-kernel argument in \(H_B\) kills the pointwise kernel on \(B\cap O\), so charge inside \(B\).

Likewise \(\lambda(G,p)\le\lambda(K,p)+\ell(G/K)\) for \(K\triangleleft G\). Test the image of \(H_p\cap K\). If trivial, project the stabilizer pair to \(G/K\). Otherwise apply the preceding conjugate-kernel argument to the \(H\cap K\)-orbits. Ordinary \(\ell\) is subadditive under extensions by simplicity.

CITED · Use O'Nan–Scott and solvability of outer automorphism groups as formulated in the note. PROVED · Induct on degree \(m\) of the first pair's faithful orbit. Blocks add logarithms. An almost simple group cannot have the prescribed transitive normal kernel with nonsolvable quotient. In affine degree \(q^e\) with prime \(q\), choose \(l=3\) or 5 different from \(q\). Each factor costs one \(l\)-valuation. Summing \(v_l(q^i-1)\) over multiples of the multiplicative order of \(q\bmod l\) costs at most \(e\log_2 q+e/2\). In diagonal type \(T^a\) has size at most \(m^2\), so its charge is at most \(2\log_2 m/5\), with a further \(a/4\) from \(S_a\) by the 5-valuation. In product degree \(q^a,\ a\ge2\), the charge is at most \(a(2\log_2 q-1)+a/4\). These bounds suffice since \(m\ge5\).

## Limits

CHECKED · Without the kernel test one can spend unrelated factors on disjoint orbits. Without transitivity the stabilizer need not surject. In the application \(\log_2 |O|+\lambda\) pays either for halving the orbit or for one certified pair.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. Continuous gauge orbit volume has no corresponding finite permutation degree bound.
- Polynomial-time graph isomorphism (2026-12-22) · ARGUED, relevant to eliminating repeated individualization. Polynomial branching for logarithmically many rounds still permits quasipolynomial time.
