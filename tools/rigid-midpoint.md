---
name: Midpoint coercivity after Procrustes alignment
does: Turn squared-distance error into a sharp displacement radius on a slice transverse to rigid motions.
use_when: A global search localizes pair distances and a local Hessian certificate needs coordinates modulo rotations.
kind: rigidity
field: Distance geometry
status: proved
checked: CHECKED by Codex by compression onto the reference column space and expansion of the midpoint Gram difference.
source: https://doi.org/10.5281/zenodo.25652619 §6.2, Theorem 6.1, pp. 14–15
found: 2026-12-26
---

## Statement

**PROVED** for eight points in three dimensions. **CHECKED** dimension-free version. Let $X,Y$ be real $n\times d$ row configurations, $\mathbf1^TY=0$, $Y^TY\succeq\lambda I$, and $0\le\epsilon<\lambda$. After any one fixed relabeling assume
\[
\sum_{i<j}(\|X_i-X_j\|^2-\|Y_i-Y_j\|^2)^2\le 2\epsilon^2.
\]
Some translated and orthogonally transformed $Z$ of $X$ satisfies $\mathbf1^TZ=0$, $Y^T(Z-Y)$ symmetric and $\|Z-Y\|_F^2\le\epsilon^2/[2(\lambda-\epsilon)]$.

## Why it works

Center $X$ and rotate or reflect by a polar factor so $C=Y^TZ$ is positive semidefinite. Double centering the distance matrix and multiplying by $-1/2$ gives $\|ZZ^T-YY^T\|_F\le\epsilon$. Thus $C^2\succeq (Y^TY)^2-\epsilon Y^TY\succeq\lambda(\lambda-\epsilon)I$. The $d$th eigenvalue bound also gives $Z^TZ\succeq(\lambda-\epsilon)I$. Hence $M=(Z+Y)/2$ has $M^TM\succeq(\lambda-\epsilon)I$. For $D=Z-Y$, $M^TD$ is symmetric. Squaring $MD^T+DM^T$ in Frobenius norm gives $2\operatorname{tr}(M^TM D^TD)+2\operatorname{tr}((M^TD)^2)$, with nonnegative last term.

## Limits

All pair errors enter after one correspondence. The bound degenerates at rank loss and allows reflections. The numerical basin for the Morse cluster was not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. A small patch of SU(2) holonomies gives unit quaternions. Test rank and orientation before aligning. Near the identity the uncentered data approach rank one, and general translations and reflections are not gauge transformations. Reject direct gauge fixing this way.
