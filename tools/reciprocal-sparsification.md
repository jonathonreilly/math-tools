---
name: Spectral sparsification with reciprocal weight control
does: Reweight a positive rank-one decomposition to bound the total cost of a unit on each retained term.
use_when: Rounding costs inversely proportional to surviving weights defeat sparsity by count.
kind: comparison
field: Spectral graph theory
status: proved
checked: Codex checked the inverse update, dyadic rounding and constant 4000.
source: https://hexagonmath.org/2612.08219v1 §3, spectral reweighting lemma
found: 2026-12-26
---

## Statement

PROVED. Let $L=\sum_{e=1}^n c_e x_e x_e^\top\succ0$ for nonzero real vectors and positive $c_e$. Write $R_e=x_e^\top L^{-1}x_e$. There are $d_e$ either zero or $2^j c_e$ with integer $j\ge0$ such that
$$0.3L\preceq\sum d_e x_e x_e^\top\preceq1.7L,\qquad
\sum_{d_e>0}d_e^{-1}\le4000\sum c_eR_e^2.$$

## Why it works

PROVED. Start with current matrix $A=L$ and sum $U=0$ of processed original terms. Maintain $H=A-0.7L+0.4U$, $J=1.3L+0.4U-A$. At $(c,x)$ set $g=\max_{B=H,J} x^\top B^{-1}x$. Round $\min(1,cg/\epsilon)$ upward to a power of two $p\le1$, $\epsilon=0.15$. Test retaining weight $c/p$ with probability $p$, otherwise zero, adding the original term to $U$ either way. Choose a positive-probability option not increasing reciprocal charges plus
$$4\epsilon^{-2}\sum_{\text{unprocessed }e} c_e\sum_{B=H,J}(x_e^\top B^{-1}x_e)^2.$$

CHECKED. For $p<1$ either slack increment $t xx^\top$ has $|t|g\le0.21$, $Et=0.4c$, $rEt^2\le\epsilon c$ for $r=x^\top B^{-1}x$. With $Q=u^\top B^{-1}u$, $h=(u^\top B^{-1}x)^2\le Qr$, the updated square $(Q-th/(1+tr))^2$ is at most $Q^2-2Qht+5Qhrt^2$. Since $5\epsilon<0.8$, the expectation cannot rise. For $p=1$ both slacks grow. The removed term covers $p^2/c\le4cg^2/\epsilon^2$. Initially $8/(0.3^2\epsilon^2)<4000$.

## Limits

ARGUED. The loss is a fixed spectral distortion, with no direct bound on trace error. I did not check the global rounding algorithm. The application grounds one vertex per component and interpolates squares between integer flows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — failed as a direct determinant comparison. Fixed relative errors can add in every mode of a log determinant. Test whether the altered terms cancel exactly in the two volumes before using the estimate.
