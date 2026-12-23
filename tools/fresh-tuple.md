---
name: A fresh tuple for descent of ordered values
does: Makes a term single-valued on a type even when two realizations cannot be exchanged directly.
use_when: Indiscernibility holds for concatenated tuples but the two proposed witnesses can overlap.
kind: logic
field: Set theory without choice
status: proved
checked: Codex checked the two swaps, code independence and the first-order graph construction. The forcing extension is an input.
source: https://arxiv.org/pdf/2612.33586 §§6–7 Lemmas 5–7 and Theorem 4 pp. 8–11
found: 2026-12-22
---

## Statement

PROVED in Monro's third model. CHECKED abstract form — Fix a structure with bases \(b_s,b_t\), strict linear orders \(D_q\) definable from \(b_q\) for \(q=s,t\), and a definable system of codes \(e=(\xi,a,\tau)\). Here \(\xi\) indexes a partial term, \(a\) is a finite tuple of allowed parameters and \(\tau\) a finite type of auxiliary tuples over \(a,b_q\). A witness \(u\) of type \(\tau\) gives the term value \(f_\xi(a,b_q,u)\) when defined in \(D_q\). Assume the following.

1. Every element has at least one such representation. All codes and evaluations are interpreted uniformly inside the structure.
2. Equal types of single and concatenated auxiliary tuples over the displayed parameters preserve definedness and comparisons of the term values.
3. For any two potential witnesses \(u,v\) of the same type there is \(w\) of that type with \((u,w)\) and \((w,u)\) of the same type, and likewise with \(v\) in place of \(u\).
4. The bases are indiscernible for formulas with the code indices and arbitrary **finite unions** of the allowed parameters. Witnesses in these formulas are quantified. Separation for the resulting graph is available.

Then codes are single-valued on each side and matching equal codes gives an internal order isomorphism \(D_s\cong D_t\). No choice function on witnesses is needed.

## Why it works

CHECKED — The term is defined at \(w\) when it is defined at \(u\). Either strict comparison between their values reverses under the swap, contradicting asymmetry. Totality forces equality. Apply this twice. The formulas for existence of a value, common value of two codes and strict comparison of two values transfer between bases by assumption 4. These give a total bijection preserving order by separating from \(D_s\times D_t\) the pairs sharing some code.

In the paper the three levels are nested families of generic sets. Types record level, equality and membership. Lower parameters come only from level one. Two fresh top indices agree over the finitely many named level-two sets. To make \(w\), assign its internal and base bits as prescribed and set every possible membership bit between it and the two old tuples to zero. An overlap merely repeats a zero. Fresh coordinates can be added to every finite condition. Genericity realizes this requirement.

## Limits

CHECKED — With two incomparable points, even a perfectly symmetric swap allows two distinct values. Allowing arbitrary level-two parameters also fails in the paper since some element of the symmetric difference distinguishes the two top sets. Pairwise existence of external bijections alone would not give an internal graph. I did not rebuild the forcing argument for indiscernibility.

## Tried on

- Yang–Mills (2026-12-22) — No direct use seen. Degenerate states in one transfer eigenspace need not carry a definable strict linear order preserved by gauge symmetry.
