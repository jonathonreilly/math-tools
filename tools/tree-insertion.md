---
name: Protected leaves in nested power means
does: A log insertion or mixed derivative of a nested integral becomes an explicit weighted sum over sampled trees.
use_when: Differentiating a normalized hierarchical law creates denominators at every depth.
kind: algebraic
field: Diluted spin glasses
status: proved
checked: CHECKED by Codex — derived the path-density exponents by counting incoming and outgoing edges and checked the first two log coefficients. The model interpolation is outside this check.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mezard-Parisi-formula-for-diluted-spin-glasses-September-23-2026/build/sections/trees.tex#L14-L108 §3, insertion calculus | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mezard-Parisi-formula-for-diluted-spin-glasses-September-23-2026/build/sections/trees.tex#L178-L305 §3, expansion rules
found: 2026-12-22
---

## Statement

**PROVED.** Fix \(0=m_0<m_1<\cdots<m_L=1\) and successive probability kernels \(K_d\) conditional on their entire prefix. Keep the root fixed. For positive bounded \(A\) bounded away from zero, put \(Y_L=A,\ Y_{d-1}=(K_dY_d^{m_d})^{1/m_d}\), and \(K_d^A=(Y_d/Y_{d-1})^{m_d}K_d\). Retain unary vertices in a tree of paths to depth \(L\), drawing children independently given the prefix. At each internal \(v\) with \(n_v\) children and depth \(d\), write \(\gamma_v=m_d-n_vm_{d+1}\).

For \(A=1+tD,\ c=|t|\|D\|_\infty<1\),
\[
 \log Y_0=\sum_{k\ge1}(-1)^{k-1}t^k E\prod_{a=1}^k D^a/k.
\]
Start each term with one path. Given \(n\) leaves, choose \(v\) with probability \(-\gamma_v/n\) and grow a new independent branch there to the terminal depth. Sample under the original kernels. After \(k=K\) the tail costs at most \(c^{K+1}/((K+1)(1-c))\).

For a fixed old tree, anchor leaf \(*\), bounded old test \(H\), and \(A=1+\sum t_jD_j\) with bounded directions, the mixed derivative once in each variable at zero of \(E^A[H/A^*]\) is obtained by assigning directions in order. Choose an unused old nonanchor leaf with coefficient one, or a new branch at \(v\) with coefficient \(\gamma_v\) computed on the current tree. Multiply coefficients and average \(H\prod D_j^{a_j}\) over original kernels, summing all histories.

## Why it works

**CHECKED.** Multiplying the likelihoods leaves one \(A\) per leaf and \(Y_v^{\gamma_v}\) internally. An inverse leaf factor cancels any further differentiation there. A derivative of \(\log Y_v\) samples a fresh tilted continuation with terminal \(D/A\), protecting that new leaf. Summing \(-\gamma_v\) cancels every interior edge and leaves \(n\). For the log expansion the first derivative protects the first leaf, so only fresh negative coefficients remain. The second coefficient is \(-\tfrac12\sum_{d<L}(m_{d+1}-m_d)E[(E[D\mid\mathscr F_d])^2]\).

## Limits

**CHECKED.** This is a finite-depth identity. Conditional independence concerns draws from the specified kernels. A log insertion near a zero of the weight can give a useless series tail.

## Tried on

- **ARGUED · SU(2) (2026-12-22), untested.** For positive nested block integrations, try retaining the common scalar explicitly while expanding a residual insertion. Reject if the kernel hierarchy cannot be made exact or if the truncation cost times the block count is unbounded. No physical branching law follows from the calculus.
