---
name: One-coordinate descent from a tensor correlation
does: Extracts a one-input predictor with a guaranteed squared-error improvement from a weak product correlation.
use_when: A multi-copy witness is available but each update must use a single coordinate and respect symmetries.
kind: comparison
field: Probability and statistical complexity
status: proved
checked: Reader derived the norm ratios, common-prefix contraction and optimal step size. The Gaussian hybrid simulation and bit costs were not checked.
source: Learning step https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000188-planted-clique-to-tensor-pca/tex/tensor-pca.tex#L166-L185 | Stage norm estimate https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000188-planted-clique-to-tensor-pca/tex/tensor-pca.tex#L224-L235
found: 2026-12-22
---

## Statement

PROVED · Parameter form. On a probability space take real \(r\) with \(\|r\|_2\le1\) and \(F_t\) on the \(t\)-fold product with \(\|F_t\|_2\le1,\ t\ge1\). Assume \(|\langle F_t,r^{\otimes t}\rangle|\ge\delta>0\). Contract the last variable successively against \(r\) to form \(F_{t-1},\ldots,F_0\). For \(\Gamma\ge\delta^{-2/t}\) some \(1\le i\le t\) has a one-variable function
\[
\phi(y)=\mathbb E_z F_{i-1}(z)F_i(z,y),\qquad
a=\langle\phi,r\rangle\ge\delta^2,\quad \|\phi\|_2^2\le\Gamma a^2 ,
\]
where \(z\) has \(i-1\) coordinates. For any orthogonal projection \(\Pi\) fixing \(r\), a step \(\beta\in[1/(2\Gamma a),1/(\Gamma a)]\) gives
\[
\|r-\beta\Pi\phi\|_2^2\le\|r\|_2^2-3/(4\Gamma).
\]

## Why it works

CHECKED · The squared norms increase from \(F_0^2\ge\delta^2\) to at most one. Some adjacent ratio is at most \(\Gamma\). The shared prefix gives \(a=\|F_{i-1}\|^2\) exactly and Cauchy–Schwarz bounds \(\|\phi\|^2\le a\|F_i\|^2\). Expand the square and minimize \(2u-u^2\) on \(1/2\le u=\beta\Gamma a\le1\). The upper endpoint gives the stronger gain \(1/\Gamma\). For \(r=(f-g)/2\) with \(|f|\le1\), clip \(g+2\beta\Pi\phi\) to \([-1,1]\) without worsening the error.

## Limits

CHECKED · Independent prefixes in the two factors destroy the identity. For \(F_2(z,y)=r(z)r(y)\) and a centered unit sign \(r\), replacing the common prefix by independent ones gives zero at \(i=2\). Computing the contraction may require access to \(r\). The paper uses independent tails, a common prefix and fresh validation samples. No efficient evaluator follows from the Hilbert space statement alone.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. A signal from independent replicas could nominate a single gauge-invariant slow observable by projecting the extracted function onto invariant tests. Check first whether the witness uses a shared boundary. That changes the product law and invalidates the norm calculation unless one conditions first. Finding a slow test could refute an estimate, never certify the missing upper bound.
- Planted clique conjecture (2026-12-22) · ARGUED, relevant to transferring weak multi-sample distinguishers. Access to the residual is the first computational obstacle.
