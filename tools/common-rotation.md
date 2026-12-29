---
name: Recover a typical logarithm by one common phase rotation
does: Upgrade a near-maximal low-order coefficient to a high-probability lower bound for a multiaffine polynomial.
use_when: The inputs lack rotational invariance and separate integration would lose a constant per variable.
kind: concentration
field: Non-Hermitian random matrices
status: proved
checked: CHECKED by Codex by the common-phase integral, a uniform clipping estimate and conditional resampling.
source: https://doi.org/10.5281/zenodo.25645242 §7, Lemmas 7.1–7.4, pp. 11–13.
found: 2026-12-28
---

## Statement

**PROVED** in the determinant setting. **CHECKED** sufficient polynomial form. For \(N\to\infty\) take multiaffine complex \(P_N\) in at most \(CN\) independent complex inputs \(\xi_i\), with \(|\xi_i|\le B,\ B\ge1\) and \(\sup_z\Pr(|\xi_i-z|\le t)\le C_0 t^\alpha\) for \(0<t\le1,\ \alpha>0\), all constants uniform. Suppose a monomial on \(o(N)\) coordinates has coefficient \(c_N\) with \(\log|c_N|\ge N\phi-o(N)\) for fixed real \(\phi\), and the log supremum on the closed radius-\(B\) polydisc is at most \(N\phi+o(N)\). Then \(N^{-1}E\log|P_N(\xi)|\to\phi\) and for each \(\epsilon>0\),
\[
 \Pr(\log|P_N(\xi)|<N(\phi-\epsilon))\le e^{-c_\epsilon N}
\]
eventually.

## Why it works

Normalize each affine slice \(a+b\xi\) by \(\max(|a|,|b|)\). If the normalized slope is below \(1/(2B)\), the modulus stays above \(1/2\). Otherwise small balls give uniformly exponential tails for the absolute log. Integrating the selected coordinates costs \(O(1)\) each relative to the log of their coefficient polynomial \(Q\), with \(Q(0)=c_N\). Fourier extraction on their unit circles preserves the uniform upper bound for \(Q\).

**CHECKED.** For each remaining realization apply Jensen's formula to \(z\mapsto Q(z\xi)\). The circle mean of \(N^{-1}E\log|Q(e^{it}\xi)|\) is at least \(N^{-1}\log|c_N|\). Its supremum has the same limit. Rotating one input through \(t\) changes the normalized slice's expected log by \(O(h^\alpha+B|t|/h)\) after clipping at modulus \(h\). The slice normalization cancels. Telescope over \(O(N)\) inputs, divide by \(N\), and choose \(h=\sqrt{|t|}\). A fixed deficit at angle zero would persist on an arc of fixed length.

For the lower tail, a Doob difference is a conditional mean of the difference after resampling one input. The slice normalization cancels again. Conditional Jensen gives a uniform conditional exponential moment for the absolute difference. Zero conditional mean then gives an mgf bound \(e^{C s^2}\) for small \(s\) by Taylor's formula. Iterate and optimize.

## Limits

The upper bound must control rotations, not just a real input box. Multiaffinity, independence and uniform small balls enter the dimension-free continuity per coordinate. This gives subextensive errors, with no absolute \(o(1)\) control.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. The normalization loses precisely the finite-volume scale of interest. Separate \(o(D^4)\) errors fail the test. No use without a common cancellation before this argument.
- Random nonnormal spectra (2026-12-28), ARGUED. Search for a large low-order coefficient via boundary matching. An extensive matching or a much larger complex supremum kills this route.
