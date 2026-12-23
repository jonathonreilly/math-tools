---
name: Square-zero extension for simultaneous defect lifts
does: Packages two operator defects into an extension where a grading-inverse parameter lifts by one polynomial correction.
use_when: Defects exist in a represented quotient but continuous linear choices of their lifts are unavailable.
kind: algebraic
field: Graded bivariant K-theory
status: proved
checked: Codex checked associativity and the correction in the noncommutative case, including a nonsplit quotient.
source: https://arxiv.org/pdf/2612.34565 §5 Theorem 5.1, Lemma 5.2 and Example 5.3 pp. 23–25
found: 2026-12-22
---

## Statement

PROVED in the source’s graded Fréchet setting. CHECKED algebraic version — Over \(\mathbb C\) let \(D\) be an associative algebra with involutive automorphism \(\gamma\), and \(q:J\to J/K\) a surjective graded \(D\)-bimodule quotient. Suppose linear \(C,H:D\to J/K\) are odd and even respectively and satisfy
\[
C(dd')=C(d)d'+\gamma(d)C(d'),\qquad H(dd')=H(d)d'.
\]
Form the triples \(P=\{(d,c,h):q(c)=C(d),q(h)=H(d)\}\) with product
\[
(dd',\,cd'+\gamma(d)c',\,hd')
\]
and grading \((\gamma d,-\gamma c,\gamma h)\). Projection to \(D\) is surjective with square-zero kernel and the coordinate maps lift the defects on \(P\).

For any such square-zero graded quotient in external unitizations and \(\eta\in1+D\) satisfying \(\gamma(\eta)\eta=1\), choose **any** lift \(v\in1+P\), put \(n=\gamma(v)v-1\), and use \(\omega=v(1-n/2)\). Then \(\omega\) lifts \(\eta\) and \(\gamma(\omega)\omega=1\).

## Why it works

CHECKED — The middle coordinate of either triple product is \(cd'd''+\gamma(d)c'd''+\gamma(dd')c''\). The other coordinates associate directly. Two kernel elements multiply to zero. Crucially \(\gamma(n)v=vn\), so the corrected product is \((1+n)(1-n/2)^2=1\), without commuting \(v,n\). The correction fixes already symmetric endpoints of a lifted path.

For the source, \(C(d)=F\rho(d)-\rho(\gamma d)F\) and \(H(d)=(1-F^2)\rho(d)\) with odd \(F\). The device lets a Fourier parameter pass through the defect algebra in a product of cycles.

## Limits

CHECKED — For odd \(t\) modulo \(t^3\) over the quotient modulo \(t^2\), \(1+t\) lifts symmetrically to \(1+t+t^2/2\). No lift of \(t\bmod t^2\) squares to zero. The construction gives a parameter, not an algebra section. Analytic continuity needs the source's closed spaces and continuous actions. I did not check all topological tensor product or classification arguments.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Formal first-order gauge defects fit a square-zero truncation, but repeated blocking multiplies errors. A surviving second-order error without a summable bound kills this application.
