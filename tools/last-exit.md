---
name: Certifying all future minima by finite first returns
does: Turn the absence of long escapes from one level into an exact classification of every infinite strict survivor below it.
use_when: A deterministic positive-integer orbit may have arbitrarily tall excursions and the question concerns future records.
kind: computation-to-proof
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex for the return graph, positive-stride clipping and logarithmic telescope.
source: https://doi.org/10.5281/zenodo.25645028 §§2–5, pp. 2–4, Theorems 1, 4, 5.
found: 2026-12-28
---

## Statement

**PROVED.** Let \(T\) map the positive integers into themselves, \(C\) a finite target cycle, \(X\ge\max C\) integral. If for some \(L\ge1\)
\[
 Q_L(X)=\{x\le X:T^j x>X\ \text{for every }1\le j\le L\}=\varnothing,
\]
then all seeds at most \(X\) are eventually periodic. Form \(U(x)=T^{r(x)}x\) at the first positive return to \([1,X]\), and \(m(x)=\min_{j\ge0}U^j x\). A seed \(x\le X\) avoids \(C\) forever with \(T^j x>x\) for all \(j\ge1\) iff its \(U\)-orbit avoids \(C\) and \(m(Ux)>x\).

For any injective orbit avoiding \(C\), let \(v_0\) be its least value. Put \(F(n)=\min_{j\ge1}T^j n\) and let \(P\) be the global set of avoiding strict survivors. Then for all \(X\ge v_0\),
\[
 \sum_{n\in P,\,n\le X}\log(F(n)/n)\ge \log((X+1)/v_0).
\]
Using only the first \(L\) steps to test survival and take minima gives an upper bound on the left side.

## Why it works

**CHECKED.** At level \(X\), only the positive-time returns can lower the record or visit the target. Assign each terminal cycle its minimum and propagate minima and basin flags backwards. Testing the successor excludes the initial value. Independently, on an injective orbit the successive suffix minima \(v_{i+1}=F(v_i)\) are strictly increasing and in \(P\). Their consecutive log gains telescope through the first value above \(X\).

For \(T(mq+r)=a_r q+b_r\) with integer \(m\ge2,\ a_r>0\), retain a cell \(x=x_0+Hq,\ T^j x=y_0+dq,\ 0\le q<n,\ H,d>0\). Split \(q=s+(m/g)t\), \(g=\gcd(d,m)\), \(0\le s<m/g\). The next residue \(r=(y_0+ds)\bmod m\) is fixed. The next value starts at \(a_r\lfloor(y_0+ds)/m\rfloor+b_r\) and increases in steps \(a_r d/g\). Clip the prefix at most \(X\), recording those first returns. Remaining children partition the survivors exactly. Start from \(x=y=1+q,\ n=X\).

## Limits

Cofinal empty levels imply eventual periodicity, leaving competing cycles to exclude. Conversely convergence to \(C\) gives a finite maximum return time at every such level. A single large certificate cannot settle escape from all seeds. The reported finite enumerations, reverse paths and separate ratio search were not rerun.

## Tried on

- Collatz conjecture (2026-12-28), ARGUED, open. Apply the progression split to even \(n\mapsto n/2\) and odd \(n\mapsto(3n+1)/2\). CHECKED at \(X=3\) the seed 3 travels through 5 and 8 before 4 and then 2, so the first-return lag is 4. This rejects any universal lag 3 for that level. A proof needs unbounded levels and cycle control.
- Yang–Mills (2026-12-28), ARGUED, no use found. A scale recursion on a continuous space lacks the finite return graph and ordered integer records.
