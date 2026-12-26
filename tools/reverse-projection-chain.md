---
name: Error accounting for reverse projection chains
does: Compare a sequence of successful projections with the first event using only neighboring implication errors.
use_when: Only adjacent tests commute and conditioning on a rare trigger threatens to amplify errors.
kind: bound
field: Quantum probability
status: proved
checked: CHECKED by hand here, telescoping on a purification and an exact two-step rotation counterexample.
source: https://arxiv.org/pdf/2612.39952 Theorem 3, Supplement Theorem S39 and Remarks S42–S43, pp. 34–36
found: 2026-12-26
---

## Statement

**PROVED.** In a finite-dimensional Hilbert space let \(\rho\) be a density matrix and \(P_1,\dots,P_n,Q\) orthogonal projections (self-adjoint idempotents). Assume \([P_i,P_{i+1}]=[P_1,Q]=0\) for the indicated neighbors and endpoint. Set
\(K=P_1\cdots P_n,\ \epsilon_i=\operatorname{Tr}\rho P_i(1-P_{i+1})\).
With \(p=\operatorname{Tr}K\rho K^*\) and \(pD=\operatorname{Tr}((1-Q)K\rho K^*)\) one has
\[
 \left|\sqrt{pD}-\sqrt{\operatorname{Tr}\rho P_1(1-Q)}\right|
 \le\sum_{i<n}\sqrt{\epsilon_i}.
\]
The product \(pD\) remains defined if \(p=0\). If all \(\epsilon_i=0\), \(QP_n\rho=P_n\rho\), and \(\operatorname{Tr}\rho P_1>0\), the reverse conditioning sequence starting with \(P_n\) is defined. Its signed losses of \(Q\) after that initial step sum to \(D\), with \(p=\operatorname{Tr}\rho P_1\).

## Why it works

**CHECKED.** In Hilbert–Schmidt norm apply the reverse triangle inequality to \((1-Q)K\sqrt\rho\) and \((1-Q)P_1\sqrt\rho\). The difference uses
\(P_1-K=\sum_{i<n}P_1\cdots P_{i-1}(1-P_{i+1})P_i\).
The last two factors give squared norm \(\epsilon_i\) on \(\sqrt\rho\), and every prefix contracts. At zero error every suffix applied to \(\sqrt\rho\) reduces to its first projector. The squared norms are nondecreasing in the starting index.

## Limits

**CHECKED.** For general channels one cannot sum worst losses restricted to certain inputs. Two successive \(30^\circ\) planar rotations from the first coordinate lose \(3/4\) of its weight, versus \(1/4+1/4\) on fresh certain inputs. Signed changes on the actual inputs telescope. This is a separate illustration of Remark S42. I did not check the hardware or complexity claims.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Compare nested gauge or sector filters on the same normalized transfer state. Check adjacent commutation and whether the square-root costs stay summable per physical block. If a fixed error is paid on each fine slice this fails. Exact invariance of a neutral subspace does not bound its complementary trace.
