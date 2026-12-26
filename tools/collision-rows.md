---
name: Collision jets certified by a slice profile
does: Certifies injectivity after colliding fat points and degenerating a basis to exponential modes.
use_when: A total dimension count looks right but concentration on individual exponent rows may destroy rank.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked the signed theta tails, row corrections and the integral endpoint loss by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nagatas-Conjecture-for-Plane-Curves-September-23-2026/main.pdf §§2.2, 3.1, 4.1–4.4 and 5.1–5.3
found: 2026-12-26
---

## Statement

**PROVED** steps combined. Fix positive integers $q,m$. For every sufficiently small $\tau>0$ let a finite-dimensional space of holomorphic functions on a bidisk about zero have a basis indexed by one fixed finite $S\subset\mathbb C^2$. Suppose the functions indexed by $(j,K)$ converge, with derivatives through the required orders, to $e^{Kx+jy}$ as $\tau\downarrow0$. Put $N_K=\#\{j:(j,K)\in S\}$. If
\[
 N_K\le m,\qquad \#\{K:N_K\ge t\}\le q(m-t+1)\quad(1\le t\le m,\ t\text{ integral}),
\]
then for small $\tau$ the mixed jets at zero with $0\le b<m,\ 0\le\ell<q(m-b)$ (orders in $y,x$ respectively) are injective. For each such fixed $\tau$, all configurations of $q$ distinct sufficiently near points $(x_i,0)$ admit no nonzero member of order $\ge m$ at every point.

## Why it works

An alleged sequence of collisions has a subsequence of unit coefficient vectors converging in the **fixed** space. Each $\partial_y^b f(x,0)$ acquires order $\ge q(m-b)$ by counting zeros in a small disk, including the identically zero case. Across different spaces compare minors instead. The limiting rows are $K^\ell j^b$. Sort heights by decreasing counts. On row $i$ correct the residual by $\prod_{a<i}(K-K_a)$ times a polynomial in $j$ of degree $<N_i$. The bound $i\le q(m-N_i+1)$ fits every monomial.

**CHECKED** source recipe. For a theta block $f(\tau z)=\epsilon\tau^\sigma z^{-n}f(z)$, $n\in\mathbb N_{>0}$, $|\epsilon|=1$, $\sigma,x_0$ real, use $z=\tau^{x_0}e^x$, $U=\sigma-nx_0\notin\mathbb Z$. In each class choose $U<K<U+n$ and normalize the $K$ term to $e^{Kx}$. The $\pm t$ neighbours at distance $nt$ have powers of $\tau$ equal to $nt(t-1)/2$ plus $t(K-U)$ or $t(n-K+U)$, so every fixed derivative tail tends to zero on compact disks.

For integral exponent pairs it suffices that slice widths be at most $m\lambda$ and heights with width $\ge s$ lie in an interval of length $q(m\lambda-s)$ for $0\le s\le m\lambda$ (use nonempty slices), with $0<\lambda<1$, $q(1-\lambda)m\ge1$. Set $s=t-1$ and pay one endpoint.

## Limits

The cubic application first specializes universal plane sections to the normal bundle. Dividing the forced zeros at nine points leaves $q=r-9$ moving points. Strict slope slack permits a common power to absorb rounding. At integral $U$ two extreme modes may tie. The square case uses a separate nontorsion argument. I did not verify the full marked cubic construction.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Injectivity of a finite truncation gives no uniform lower singular value.
- SHGH conjecture on plane linear systems (2026-12-26) — **ARGUED, untested.** Replace $q(m-b)$ by $\sum_i(m_i-b)_+$ for unequal centres and test the sorted rows first. A deficient row budget kills this certificate alone.

