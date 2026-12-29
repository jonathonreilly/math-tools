---
name: A two-edge detour with summable normalized error
does: Bypass a forbidden symmetric intermediate state while turning a first-order path-count loss into a common scalar.
use_when: Two nested transfers nearly permute endpoints but their path counts have a nonsummable common loss.
kind: comparison
field: Abacus combinatorics and projective characters
status: proved
checked: Codex independently counted the two terminal configurations and simplified the relative error.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Donovans-Conjecture-over-Algebraic-Closures-of-Prime-Fields-September-24-2026/main.pdf §6, second exceptional cohook move and condition-number lemma
found: 2026-12-28
---

## Statement

**PROVED** in the cohook calculation, restated for sets. Start with three sets \((B,B\cup A,B\cup C)\), \(B\) disjoint from \(A\cup C\), \(|A|=m,\ |C|=m-1,\ m\ge2\). Put \(\rho=|C\setminus A|\le W\). A transfer \(i\to j\) moves one element absent from the destination between sets numbered \(0,1,2\). Count paths with schedule
\[
 (1\to0)^{m-1},\quad 2\to1,\quad 1\to0,\quad (2\to1)^{m-2}.
\]
This avoids the cumulative edge counts \((m,0)\). Divide the endpoint counting measure by \(m!(m-1)!(1-1/m)\). Its \(\ell^1\) distance from unit mass at \((B\cup A,B\cup C,B)\) is exactly
\[
 \rho(\rho+2)/(m-1)^2 .
\]

## Why it works

Leave \(a\in A\) behind and choose \(b\in C\setminus\{a\}\) on the second move. There are \(m(m-1)-|A\cap C|=(m-1)^2+\rho\) pairs. Moving \(a\) next always gives the rotation. Moving \(b\) instead requires \(b\notin A\) for entry and \(a\notin C\) for final clearance. There are \(\rho(\rho+1)\) such pairs. Both counts carry the same ordering factor \((m-1)!(m-2)!\). After division the excess at the rotation is \(\rho/(m-1)^2\), and the rest is off target. All terms have the same sign.

## Limits

**CHECKED.** Without extracting \(1-1/m\), even \(\rho=0\) leaves a harmonic loss. The scalar is harmless for a [cone inclusion](cone-transfer.md), potentially decisive for an absolute estimate. To pass from column sums to Euclidean operator errors the paper uses bounded endpoint dimensions. I did not verify every abacus identification in the surrounding classification.

## Tried on

- **Yang–Mills (2026-12-28), open as a cancellation test.** For a proposed expansion in blocking steps isolate the common volume factor before taking absolute values. Require its logarithm to cancel exactly between the sixteen small boxes and the large one. A boundary-dependent first-order contribution kills this analogy. There is no identified Wilson transfer schedule with the stated hypotheses.
