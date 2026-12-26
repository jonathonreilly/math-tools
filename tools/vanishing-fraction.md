---
name: Thinning a model while retaining fixed comparison cuts
does: Shrink all prescribed upper ranks while the same model still dominates a countable family of locally small errors.
use_when: A single small coefficient cannot handle all the tests and witnesses must remain bounded in a sequence quotient.
kind: comparison
field: C*-algebras and trace cones
status: proved
checked: Codex checked the order of choices, the infinite-rank case and the witness bound by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026.pdf §§2.2–2.3, 3.3–3.4, 4.1–4.2, fractions of an existing model
found: 2026-12-22
---

## Statement

**PROVED** in the existing-model case. Here is the comparison core with its inputs stated explicitly. Let \(Q\) be stable, and use support ranks \(d_\tau(a)=\lim_k\tau(a^{1/k})\) for positive contractions over \(Q\), with unnormalized matrix extension of every lower semicontinuous tracial weight. Assume comparison of all these ranks gives Cuntz subequivalence \(\precsim\), and one can isomorphically fold \(Q\otimes U\) back into \(Q\) preserving every \(\tau\otimes\mathrm{tr}_U\), for the universal UHF algebra \(U\) with normalized trace. The paper obtains these properties for \(Q=B\otimes\mathcal W\otimes\mathcal K\) with \(B\) separable nuclear complex.

Suppose \(\chi_n:P\to Q\) are completely positive contractive maps asymptotically multiplicative in norm. Give countably many upper tests and countably many lower requests, on positive contractions \(a_i,x_q\) in \(P\), with fixed positive contractions \(b_i,c_q\) in \(Q\), bounded errors \(e_{q,n}\) in \(Q\), cuts \(\epsilon_i,\eta_q,\delta_q>0\), constants \(0<L_i,M_q<\infty\) and \(0<r_q(n)\to0\). Require, eventually for each test uniformly over all \(\tau\),
\[
 d_\tau((\chi_n(a_i)-\epsilon_i)_+)\le L_i d_\tau(b_i),
\quad d_\tau((|e_{q,n}|-\eta_q)_+)\le r_q(n)d_\tau(c_q),
\quad d_\tau(c_q)\le M_q d_\tau((\chi_n(x_q)-\delta_q)_+).
\]
Then there are equally multiplicative approximants \(\theta_n\) with unchanged individual norms, upper constants tending to zero for every fixed test, and eventually
\[
 (|e_{q,n}|-\eta_q)_+\precsim(\theta_n(x_q)-\delta_q)_+ .
\]
Any fixed finite multiplicity on the left can be included. In the bounded sequence algebra modulo norm-null sequences the comparison holds with right cut \(\delta_q/2\).

## Why it works

**CHECKED.** At stage \(j\) choose rational \(0<t_j\le1/j\) so \(t_jL_i\le1/j\) for \(i\le j\). Only then choose the start \(n_j\), strictly increasing, so all first \(j\) tests hold and \(jM_q r_q(n)\le t_j\) for \(q\le j,\ n\ge n_j\). On this stretch tensor with a projection of trace \(t_j\) and fold. Cut ranks multiply by \(t_j\), norms and multiplicative defects are unchanged for an isometric fold. Require that fold to be an isomorphism, as in the paper. No division by ranks occurs, so the proof includes \(0\) and \(\infty\).

For a left cut \(A\) choose \(v\) with \(v^*(B-\delta_q/2)_+v\) within \(1/n\) of \(A\), where \(B=(\theta_n(x_q)-\delta_q/2)_+\). Replace \(v\) by \(w=g(B)v,\ g(t)=\sqrt{(t-\delta_q/2)_+/t}\) extended by zero. Then \(w^*Bw\) is that same approximant and \(\|w\|^2\le2(\|A\|+1/n)/\delta_q\). These witnesses pass to the quotient.

**PROVED** source of fixed controls. For an ideal over an open \(U_0\) with strictly positive \(h\), a smaller open \(V\) compactly contained in \(U_0\) lies in the ideal support of one cut \((h-1/k)_+\). Every positive cut of an element of the smaller ideal compares with some finite sum of this controller by ideal generation. Its multiplicity may depend on the test. The ideal and rank structure results used here are **CITED** inputs to this extraction.

## Limits

The rates must be uniform in the trace at each stage. Matrix replication without the normalized extra factor inflates ranks. A shrinking right cut can make quotient witnesses unbounded. The lemma does not manufacture the original lower signals.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** Fractional ranks require normalized amplification. The actual thermal trace counts every internal state, so trace-preserving thinning would first fail on an isolated simple eigenvalue.
- **ARGUED — ideal-sensitive uniqueness (2026-12-22), worked in §§4–5.** Reserve a vanishing fraction to absorb each local error, with enough copies for the finite comparison at hand. A missing uniform lower cut kills the construction.
