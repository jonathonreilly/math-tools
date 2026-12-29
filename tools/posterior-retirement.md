---
name: Branching a posterior after retiring one column
does: Bound the information left for every retained subtuple from one shared history.
use_when: Posterior copies of an endpoint can be drawn after choosing a pivot.
kind: bound
field: Information theory
status: proved
checked: CHECKED by Codex by expanding the two orders of conditional information and comparing increments
source: https://hexagonmath.org/2612.09568v1 pp. 4–5 and 8–9, Lemmas 2 and 5, (3) and (10)
found: 2026-12-28
---

## Statement

**PROVED.** All variables finite. Let \(Z\) include \(A\), \(C\perp R\mid AD\), \(B\perp(Z,R)\mid ADC\), \(Y=(Z,B)\). Conditional on \(ABD\), the \(k\) components \(X\) of \(R\) are independent, each with \(I(A;X\mid BD)=\epsilon\). Draw \(N\) afresh from the posterior of \(A\) given \(BDR\). Then
\[
 I(Y;R\mid ND)+I(N;Y\mid BD)
 =I(Z;R\mid ADC)+k\epsilon-I(C;R\mid ADBZ)-\mathrm{TC}(R\mid BD),
\]
where total correlation is the sum of the component conditional entropies minus the joint one.

If \(R\) is iid given \(AD\) and exchangeable jointly with \(A,D,C,Z\), choose any fixed \(\ell\) of its \(k>0\) columns, \(T\), and redraw \(N_T\) given \(BDT\). The analogous left side with \(T,N_T\) is at most \(\ell\epsilon+(\ell/k)I(Z;R\mid ADC)\).

## Why it works

**CHECKED.** Expand \(I(YN;R\mid D)\) in both orders. Posterior sampling equates the \(NBDR\) and \(ABDR\) marginals. The left side becomes \(I(Z;R\mid ABD)+I(N;R\mid BD)\). The latter equals \(k\epsilon-\mathrm{TC}\). Inserting \(C\) into the former costs exactly the conditional term displayed. For subsets, increments in \(I(Z;T\mid ADC)\) increase with length. The first entropy is constant by independence and the second decreases by conditioning and exchangeability. Apply the identity on the subset and drop both losses.

## Limits

Do not condition on the history before asserting independent columns. The paper flags the omitted positive \(I(N;X\mid YD)\) in an earlier expansion. The new branching statement uses the intact remainder. I did not replay the two-stage entropy certificates or the global numerical bound.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Open. Use finite partitions of independently resampled interiors given boundary states. Test conditional total correlation and exchangeability after a pivot. Shared links or a history-dependent choice of columns defeat the proportional budget. Exact sampling alone gives no small initial information. The [collision bound](wedge-collisions.md) tests a related decomposition with squared Hilbert–Schmidt norm in place of entropy.
- **ARGUED** Four-variable entropy region (2026-12-28) — worked in the paper for an Ingleton upper bound. A scalar optimizer need not be entropically realizable.
