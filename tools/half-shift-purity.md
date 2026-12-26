---
name: Purity after resolving half-period translations
does: Uses two sets of shifted traces to bound the next purity without a vacuum normalization.
use_when: Time doubling loses a multiplicity factor and exact translation symmetries remain.
kind: decay-and-gaps
field: Transfer matrices
status: conditional
checked: Codex checked the Fourier projectors, the four-dimensional extension and the pair subtraction by hand.
source: https://github.com/aarontrowbridge/YangMills/blob/ded8bcc84ac2ef405f64bb86e6502f3c60439f50/threed/sector_tests.tex §§2–3. Sector fourth-moment bound derived in this scan.
found: 2026-12-25
---

## Statement

CHECKED. Take a nonzero positive trace-class operator $T$ commuting with a unitary representation $U$ of $G=(\mathbb Z/2)^d$. Write $Z_t(v)=\operatorname{Tr}(T^t U_v)$ for integer $t\ge1$. For each character $g$ let
\[
 s_g=|G|^{-1}\sum_v g(v)Z_t(v)/Z_t(0),\quad
 q_g=|G|^{-1}\sum_v g(v)Z_{2t}(v)/Z_t(0)^2,\quad q=\sum_g q_g .
\]
Then
\[
 \frac{Z_{4t}(0)}{Z_{2t}(0)^2}\ge
 q^{-2}\sum_g [q_g^2-(s_g^2-q_g)^2/2]_+ .
\]

## Why it works

PROVED (Trowbridge, sector device). Half-period translations on an even periodic slice generate such a group. After switching a shifted axis of length $a$ into time, the new time is $a/2$. Twice the original shifted time period minus the full spatial periods in shifted directions gives a pure spatial period of length $2t$.

CHECKED. Orthogonal character projectors give $s_g=\sum_{i\in g}w_i$ and $q_g=\sum_{i\in g}w_i^2$ for $w_i=\lambda_i^t/Z_t(0)$. In each sector $2\sum_{i<j}(w_iw_j)^2\le2(\sum_{i<j}w_iw_j)^2$. Subtract from $q_g^2$, use positivity, add and normalize. Equality holds with at most two nonzero weights per sector.

## Limits

CHECKED. A projective representation or a twist changing the Hilbert space needs a new argument. Retain also the bound from one merged sector. Alternating sums need absolute error control. Equal parity for all important states kills any improvement.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, open. On three even spatial axes use eight shifts with zero flux background. Try the last time doubling on the enlarged spatial cube. For equal small weights in distinct sectors the leading defect falls by their multiplicity. The ordinary small-box input remains open.
