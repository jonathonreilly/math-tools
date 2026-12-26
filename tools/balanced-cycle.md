---
name: First harmonic criterion for a weighted cycle
does: Characterize the minimal uniform Cayley norm of an antiperiodic shift by one Fourier mode.
use_when: Products of positive edge weights are fixed and a two-dimensional extremal eigenspace splits.
kind: bound
field: Singular integrals
status: proved
checked: CHECKED by Codex on the harmonic compression, two cuts and determinant sign
source: https://hexagonmath.org/2612.08310v1 §§2–4, endpoint form and three-gap estimate
found: 2026-12-26
---

## Statement

PROVED. Let \(m\ge2,\ g_j\ge0,\ \sum_{j=0}^{m-1}g_j=2\). On \(\mathbb C^m\) put \((W_hv)_j=e^{-hg_j}v_{j+1}\), \(v_m=-v_0\), \(h\in\mathbb R\). Then
\[
 \sup_h\|(I+W_h)(I-W_h)^{-1}\|_2=\cot(\pi/(2m))
 \quad\Longleftrightarrow\quad \sum_jg_j e^{2\pi i j/m}=0 .
\]
For positive gaps these are ray angles divided by \(\pi\) and the supremum is the \(L^2\) Cauchy singular integral norm with arclength, by the paper's Mellin reduction.

## Why it works

Write \(\alpha=\pi/m,\ c=\cos\alpha\). The bound means \(c(I+W^*W)-W-W^*\succeq0\). CHECKED. At zero the modes \(e^{\pm i j\alpha}\) are null. Compressing the derivative gives zero diagonal and off-diagonal modulus \(2\sin\alpha\,|\sum g_je^{2ij\alpha}|/m\), so any imbalance fails immediately. For fixed \(h\), cumulative differences of gaps exponentiate to a diagonal similarity. Imaginary powers are unitary, hence three-lines gives log convexity. With the mode zero only vertices with two or three nonzero gaps need testing.

PROVED. Between consecutive cuts \(j_{i-1},j_i\), set \(\beta_i=(j_i-j_{i-1})\alpha\) cyclically, \(b_i=g_{j_i},p_i=e^{-hb_i}\). Sine interpolation minimizes the interior. Divide by \(\sin\alpha\) to obtain
\[
 \sum_i \cot\beta_i (|x_{i-1}|^2+p_i^2|x_i|^2)-2p_i\csc\beta_i\,\Re(\bar x_{i-1}x_i)
\]
with the sum over both terms and \(x_0=-x_k\) for \(k\) cuts. Two antipodal cuts cancel. For three, barycentric areas give \(a_i=1-b_i=\cot\beta_i\cot\beta_{i+1}>0,\ \sum a_i=1\). The determinant is
\(4e^{-2h}\prod_i\cot\beta_i\, [\sinh^2 h-\sum_i\sinh^2(a_i h)/a_i]\).

## Limits

CHECKED. The positive wrap entry makes the cubic cross term positive. Convexity gives \(|\sinh(a_i h)|\le a_i|\sinh h|\). The two-by-two minor is \(a_i+a_{i+1}p_{i-1}^2+a_{i-1}p_{i-1}^2p_i^2-p_i^2\ge0\) by weighted AM–GM. The sign of the wrap is essential. With a periodic wrap the inverse fails at zero. I did not rederive the Mellin normalization.

## Tried on

- Yang–Mills (2026-12-26) — A scalar weighted shift ignores noncommuting holonomies and works for Abelian phases. No direct use.
