---
name: Tuning a basis count by deleting slack bases
does: Turns a nested quota construction into a certified interval of achievable matroid basis counts.
use_when: A large combinatorial step gets close to a target and many feasible sets have one unit of slack.
kind: construction
field: Matroid theory
status: proved
checked: Codex checked exchange after deletion, the residue colouring and the greedy invariant by hand.
source: https://doi.org/10.5281/zenodo.25647666 §§2, 5–7, Lemmas 2–3 and (2)–(5), pp. 2–7.
found: 2026-12-26
---

## Statement

PROVED. Let \(\mathcal B\) be the bases of a rank \(r\) matroid on \(n\ge1\) elements. Suppose \(f\) of the bases admit every single exchange with an outside element. Every \(|\mathcal B|-t\) with integer \(0\le t\le\lceil f/n\rceil,\ t<|\mathcal B|\) is achievable at the same \(n,r\). For upper quotas on a laminar family (any two sets disjoint or nested), take all feasible \(r\)-sets if nonempty. Each set with slack at least one in every nonredundant quota counts towards \(f\).

## Why it works

CHECKED. Label elements bijectively modulo \(n\), colour by sum. Take \(t\) from the largest colour among the free bases. No two differ by one swap. Deleting one free basis \(X\) preserves exchange. If the proposed exchange from \(A\) toward \(C\) lands on \(X=A-a+c\), choose \(c'\in C\setminus X\), necessarily outside \(A\) since \(a\notin C\). Then \(A-a+c'=X-c+c'\) survives. The remaining selected bases stay free.

To target \(0\le N<\binom nr\) dependent sets start with all \(r\)-sets, remainder \(R=N\), prefix cap zero at length zero. At step \(j+1\) let \(a_j\) count surviving sets tight at \(j\), and \(m_j=a_j(r-k_j)/(n-j)\) count those also using the next element. Keep cap \(k_j\) and subtract \(m_j\) if affordable, else raise it by one. For \(j<n\), \(R<a_j\) persists since the new tight count is at least \(a_j-m_j\) or exactly \(m_j\), respectively. Stop as soon as the deletion budget covers \(R\).

## Limits

The greedy stop can fail, including \(n=6,r=3,N=8\) as reported in §5. The source also uses dual hitting constraints, tail estimates and finite checks. I did not replay the enumeration or Lean proof.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Wilson weights vary continuously and no basis exchange family is identified.
- Representable matroid count spectra (2026-12-26) — ARGUED, untested. Deletion here changes the basis family on a fixed ground set. Field representability needs a separate check.
