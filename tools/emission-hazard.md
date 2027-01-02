---
name: Backward survival of a one-site logical operator
does: Compute exactly how a sequential random encoder exposes information near its initial boundary.
use_when: Backward propagation faces local rejection tests separated by independent transitive randomizations.
kind: counting
field: Quantum error correction
status: proved
checked: Codex checked the centralizer count and the one-emitter case. No simulation or threshold replay.
source: https://arxiv.org/pdf/2612.35617v1 pp. 9–10 (8)–(18), S3 pp. 13–15 for comparison
found: 2026-12-26
---

## Statement

PROVED. Use $a=k+q$ emitters, $k\ge1$ logical qubits and $q\ge0$ fresh zero ancillas. Each step independently randomizes the register by a uniform Clifford, then copies a fixed control by CNOT into a fresh zero photon which is never touched again. Keep the remaining register as output up to a final register unitary. The probability over encoders that photon $j$ alone supports a nonidentity logical Pauli is
$$\frac{2^q(4^k-1)}{4^a-1}\left(\frac{2\cdot4^{a-1}-1}{4^a-1}\right)^{j-1}.$$
In particular at $q=0$ loss of the first photon prevents exact correction regardless of later erasures.

## Why it works

PROVED. Only $Z$ on that photon can commute with its initial stabilizer pulled forward. Moving it back leaves $Z$ on the control. Each new backward Clifford refreshes any surviving nonidentity string to uniform nonidentity. At an earlier copy a control $X$ or $Y$ would flip a fresh target. At input, ancillas must carry only $I,Z$ and the logical part must be nonidentity.

CHECKED by counting a codimension-one binary symplectic hyperplane. Exclude the identity once from $2^{2a-1}$, including the string $Z$ on the control alone. For $a=1$ the survival factor is $1/3$.

## Limits

ARGUED. These events need not be independent across photons. No total decoding threshold follows. The purity approximation in (3) replaces mean logs by logs of means. The following one-sided repair does not require that replacement.

CHECKED. For fixed erasures $E$ and reference $R$, $k+\mathbb E S(E)-\mathbb E S(RE)\le\log_2(2^{k+|E|}\mathbb E\operatorname{tr}\rho_{RE}^2)$ by dimension, Rényi monotonicity and Jensen. This still requires the full purity, including omitted walls. For (S16) let $\xi_j$ be iid erasure indicators of mean $p$, $m$ the number of emitted sites, and $Z=\sum_{j=1}^m \xi_j2^{\sum_{l<j}(2\xi_l-1)}$ the contribution of the retained single-wall positions. For $0<\theta\le1$, $x=p2^\theta+(1-p)2^{-\theta}<1$,
$$\mathbb E\log_2(1+2^{-q}Z)\le 2^{-q\theta}p/(\theta\ln 2\,(1-x)).$$
Indeed $\log(1+u)\le u^\theta/\theta$, powers are subadditive and the current erasure is independent of the preceding walk. Small $\theta$ works throughout $p<1/2$.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Test a proposed flux-string analogue by conditioning on survival through one slab. Adjacent slabs share boundary data and there is no supplied uniform Clifford refresh. The fractional moment estimate would also need a bound on all wall configurations.
