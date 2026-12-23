---
name: Interpolating traces with positive binomial coefficients
does: Bounds the trace after squaring at an intermediate size using the original trace below and a coarse squared-operator estimate above.
use_when: An operator has the same positive components across a family of actions with binomial multiplicities.
kind: bound
field: Symmetric group representations
status: proved
checked: Reader checked the multiplicity count and derived the two-term bound including the maximum in the first term. The full diameter argument was not checked.
source: Young levels and low/high split https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000196-symmetric-group-diameter/tex/levels.tex#L1-L61 | Input at the larger size https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000196-symmetric-group-diameter/tex/trace.tex#L5-L61
found: 2026-12-22
---

## Statement

PROVED · Let \(\nu\) be a probability on \(S_n\) whose average in each unitary irreducible representation is positive semidefinite. Let \(T_r\) be the trace of its average action on ordered \(r\)-tuples of distinct letters, and \(U_r\) the trace for \(\nu*\nu\). For \(0\le r\le n/2\) there are common coefficients
\[
 T_r=1+\sum_{k=1}^r\binom rk b_k,\qquad U_r=1+\sum_{k=1}^r\binom rk u_k,\qquad b_k\ge0,\quad 0\le u_k\le b_k^2 .
\]
CHECKED · For any profiles of this form and \(1\le s\le t\le m\le\ell\) within their range,
\[
U_m-1\le (T_t-1)^2\max_{1\le k\le s}
\frac{\binom mk}{\binom tk^2}+
\left(\frac m\ell\right)^{s+1}(U_\ell-1).
\]
The note splits at \(t/4\). This version allows a choice after seeing both input bounds.

## Why it works

CITED · Young’s rule computes the multiplicity of shape \((n-k,\alpha)\), \(\alpha\vdash k\), from semistandard tableaux with \(n-r\) ones and \(r\) distinct larger entries. PROVED · All cells below the first row have a one above them in that row since \(r\le n-r\). Choose their \(k\) labels and a standard filling of shape \(\alpha\). The multiplicity is \(\binom rk f^\alpha\), where \(f^\alpha\) counts these standard fillings. Thus \(b_k\) is the sum of the traces at level \(k\) weighted by \(f^\alpha\). Squaring each positive block gives \(u_k\le b_k^2\).

CHECKED · For \(k\le s\), factor out the displayed maximum and bound the sum of squares of \(\binom tk b_k\) by the square of their sum. For \(k>s\) use \(\binom mk/\binom\ell k\le(m/\ell)^k\). This suppresses the coarse upper estimate exponentially in \(s\) when \(m/\ell<1\). The [commuting symmetry bound](commuting-twist-square.md) supplies that estimate in the paper.

## Limits

CHECKED · A single nonzero low level can attain the maximum term. Without positivity, cancellations can hide arbitrarily large coefficients. The tableau count can fail for \(r>n/2\). No high-level savings occur for \(m=\ell\). CHECKED · For the walk on ten letters that stays put with probability one half and otherwise chooses a uniform adjacent swap, I recovered the coefficients by finite differences of the tuple fixed-point counts. The inequality held for all 70 choices of \(s,t,m,\ell\) up to five.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. One might try an expansion in the number of separated slabs. First check the forward differences at zero of the proposed normalized trace and of its square-operator version. A negative coefficient or \(u_k>b_k^2\) kills the argument. Changing the transverse box also changes the operator, so common levels require a separate proof.
- Babai’s diameter conjecture (2026-12-22) · ARGUED, the useful test is whether a coarse larger-tuple bound beats the high-level penalty at a smaller initial mixing scale.
