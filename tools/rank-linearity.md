---
name: Repairing additivity in the rank metric
does: Find an affine matrix model on a large set from sparse approximate additive quadruples.
use_when: Low-rank defects are common enough to sample but their row and column spaces vary.
kind: rigidity
field: Additive combinatorics
status: proved
checked: Codex checked the entropy transfer through a resampled kernel, final collision count and iteration constants.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000210-gowers-u4-polynomial-inverse/gowers-u4-polynomial-inverse.pdf (pp. 2–4, Theorems 1.3 and 2.1, §§6–7, pp. 10–16)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(p\) be prime and \(\phi:\mathbb F_p^n\to\mathbb F_p^{l\times m}\). Some linear \(L\) has
\[
 \mathbb E_a\operatorname{rank}(\phi(a)-L(a))
 \le10^7\mathbb E_{a,b}\operatorname{rank}(\phi(a)+\phi(b)-\phi(a+b)),
\]
with uniform independent inputs. Separately, let \(\phi\) be defined only on \(A\subseteq\mathbb F_p^n\). If for \(r\ge1\) at least \(p^{3n-r}\) ordered quadruples in \(A\) have \(a_1+a_2=a_3+a_4\) and matrix discrepancy of rank at most \(r\), an affine \(L\) on the whole space fits within rank \(C_pr\) on at least \(p^{n-C_pr}\) elements of \(A\), with \(C_p\) depending only on the prime.

## Why it works

**PROVED.** For an odd map set \(D(a,b)=\phi(a)-\phi(b)-\phi(a-b)\). In
\(D(a,b)-D(a,c)+D(b,c)+D(a-b,a-c)=0\),
quotient in columns to remove the third term and in rows to remove the fourth. Shared subspaces selected in Lemmas 7.3–7.4 make the remaining correction depend essentially on \(a\). Symmetrizing the three inputs removes moving subspaces. The average defect becomes at most \(3/4\) of its previous value at cost at most \(10^6\) times the previous defect. Odd symmetrization costs at most twice the defect and at most doubles the starting error. The geometric sum fits \(10^7\). Discreteness gives eventual exact additivity.

For sparse equations sample a good quadruple and \(y,y'\) independently in its discrepancy kernel \(V\). **CITED** entropic Balog–Szemerédi–Gowers and polynomial Freiman–Ruzsa fit \(\phi(a)y\) by \(N_y a\) up to low conditional entropy, with side data \(w=(a_3,a_4)\). The same samples work for \(y,y',y+y'\). The defect of \(N\) applied to \(a_1\) has low entropy, hence small expected rank as \(a_1\) retains high conditional entropy. Apply the full test on \(V\).

**CHECKED.** Fixing \(V\) can reveal \(a_1\). Instead redraw \(V'\) given \((w,y)\) independently of \(a_1\). This preserves the fitted-map law and \(H(a_1\mid w,y,V')=H(a_1\mid w,y)\). To return to rank, if \(n+m-H(a,y)+H(\psi(a)y\mid y)\le t\) in base \(p\), draw \(a'\) independently conditional on \((y,\psi(a)y)\). Then \(H(a,a',y)\ge2n+m-2t\). Counting the kernel sizes of \(\psi(a)-\psi(a')\) gives one column of the pair table with sum of \(p^{-\mathrm{rank}}\) at least \(p^{n-2t}\). Ranks above \(2t+1\) contribute at most \(p^{n-2t-1}\). This proves the claimed type of fit. I did not fully verify the shared-subspace selection or the inverse theorem's integration step.

## Limits

Average rank need not control operator norm. The sparse conclusion has a prime-dependent constant and applies only on the indicated subset.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct use. Continuous holonomies have neither this additive domain nor a predictive kernel probability \(p^{-\mathrm{rank}}\).
- **Higher Gowers inverse bounds (2026-12-22), ARGUED, open direction.** For trilinear defects, first test whether conditioning on two probe vectors leaves a genuine vector space for the repair step.
