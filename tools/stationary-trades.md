---
name: Entropy growth by stationary exchanges and quotients
does: Turn many disjoint short additive relations into a logarithm-squared dimension bound.
use_when: A sum can exchange a distinguished summand with a random partner without changing the remaining law.
kind: bound
field: Additive combinatorics
status: proved
checked: Codex checked the law required for the exchange, duplicate handling and entropy accounting.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000205-three-query-lcc-bound/three-query-lcc-bound.pdf (§§6.2–6.3, pp. 12–14, Lemmas 6.4–6.7)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(v_1,\ldots,v_n\) span \(\mathbb F_2^k\). For each nonzero \(v_i\) suppose at least \(\delta n\) pairwise disjoint triples of indices satisfy \(v_i=v_a+v_b+v_c\), with \(\delta>0\). Then
\[
 k\le(4(\log_2 n)^2+2)/\delta.
\]
The following exchange bound works for any finite-valued vectors in a vector space. Let \(B\) be a uniform index, \(I\) independent of \(B\), and \(A\) another index with \(v_I+v_B-v_A\) distributed as \(v_I\). For \(S\) independent of these three, set \(\Phi(S)=H(B\mid S+v_B)\), \(X=S+v_I+v_B\). Then
\[
 \Phi(S+v_I)-\Phi(S)\ge H(A\mid I,B)-H(B\mid I,A,X).
\]

## Why it works

**CHECKED.** The entropy of \((A,X)\) is at most \(\log_2 n+H(S+v_I)=H(B,X)\) by subtracting \(v_A\). Expand \(H(A,B\mid I,X)\) in two orders to obtain the bound. No independence of \(A\) from the remainder is required.

Put \(m=\lceil\delta n\rceil\). In each matching order triples so \(v_c\ne0\). If \(B\) hits \(a\) or \(b\), with probability \(1/2\) swap it for its partner \(A\) and replace \(I\) by \(c\). Otherwise retain both indices. Start \(I\) in a stationary law of this finite transition on nonzero indices. This gives exactly the required remainder law.

Take quotients first by any nonzero value occurring at least \(m/2\) times, then by any direction \(d\) with \(H(S\mid S\bmod\langle d\rangle)>1/2\). When neither is possible fewer than half the pairs can be equal in value, as equal pairs require \(v_c=v_I\). For unequal pairs the residual uncertainty is at most half a bit since the observed sum determines the coset. Thus the exchange gains at least \(m/(2n)\). Quotients preserve all surviving matchings and never decrease \(\Phi\).

Starting from \(S=0\), there are at most \(2/\delta\) duplicate quotients. Additions cost at most \(\log_2 n\) bits each and occur at most \(2\log_2 n/\delta\) times. This pays for at most \(4(\log_2 n)^2/\delta\) entropy quotients.

## Limits

The choices use the law of the sum, never its realized value. Non-disjoint triples may invalidate the swap. I did not check the extension to arbitrary finite fields.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct route. A stationary change of a center surface would need many disjoint exact three-term exchanges surviving quotients. Sums of continuous noncommuting holonomies fail the identity.
- **Four-query local correction (2026-12-22), ARGUED, open.** Look for a stationary transition on pairs. First check whether the per-step gain survives the increase in the number of pair states.
