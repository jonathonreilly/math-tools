---
name: Bond parity and resummation of winding terms
does: Isolate a finite-ring defect below twice the circumference and resum a free overlap at fixed physical length.
use_when: The observable is additive on disconnected intervals and local sign flips act on incident couplings.
kind: multiscale
field: Integrable field theory
status: proved
checked: Codex checked support counting, radial differentiation, the alternating sign and the integrable dominating sum.
source: https://arxiv.org/pdf/2612.35971v1 §§2.2, 3.1 and App. A.1–A.2 Eqs. (A.1)–(A.23), printed pp. 25–29
found: 2026-12-26
---

## Statement

PROVED. Consider Taylor series on paths and cycles with one coupling per bond, unchanged by isomorphism, additive across components after deleting zero bonds, zero on isolated sites, and invariant under reversing signs of all bonds at any one vertex. Set all couplings to $\lambda$. Write $O_k$ for the open value on $k$ sites, $O_0=0,\ W_k=O_k-2O_{k-1}+O_{k-2}$ for $k\ge2$, and $M_L$ for the ring value, $L\ge3$. Then $W_k=O(\lambda^{2k-2})$ and below degree $2L$,
$$
M_L-L\sum_{k\ge2}W_k
$$
contains only full-cycle terms, odd on every edge, hence degrees $L,L+2,\ldots<2L$.

A summable example uses the normalized ground state of $-h\sum_j(Z_j+\lambda X_jX_{j+1})$, periodic, $h>0,\ 0\le\lambda<1$, Pauli matrices, and $N_L=|\langle 0^{\otimes L}|\Omega_L\rangle|^{-2}$ in the positive $Z$ basis. Let $\delta$ subtract $L$ times the same-coupling infinite-chain value per site. With $c_n=4^{-n}\binom{2n}n$,
$$
4\delta\log N_L=2\log(1+\lambda^L)+4L\sum_{w\ge1}(-1)^w\sum_{q\ge0}
\frac{c_{wL+q}c_q\lambda^{wL+2q}}{wL+2q}.
$$
At $\lambda=e^{-x/L}, x>0$, the limit is
$$
2\log(1+e^{-x})-\frac4\pi\int_0^\infty
\frac{\log(1+e^{-x\cosh u})}{\cosh u}\,du .
$$

## Why it works

CHECKED. Additivity kills disconnected supports. Subtraction by second differences leaves intervals using every edge. On an interval a leaf forces even powers and this propagates. On a cycle all parities agree. Every proper interval has $L$ embeddings for its length, even the one missing only a single bond. The omitted bulk tail starts at $2L$.

CITED free diagonalization gives $\log N_L=-\tfrac12\sum_k\log[(1+(1-\lambda\cos k)/|1-\lambda e^{ik}|)/2]$ at $k=(2j+1)\pi/L$. For $z_\pm=\lambda e^{\pm ik}, a_\pm=\sqrt{1-z_\pm}$, the negative log is $\log[4a_+a_-/(a_++a_-)^2]$. Radially differentiating the denominator log with factor $-2$ gives $1/(a_+a_-)-1$. Integration yields the coefficient denominator $p+q$. The grid retains $p-q=wL$ with sign $(-1)^w$, while the bulk removes $w=0$.

For fixed $w$, use $q/L=v$, then $v=w(\cosh u-1)/2$. The $q=0$ term is $O(e^{-wx}/(w^{3/2}\sqrt L))$. For positive $q$, $c_j\lesssim j^{-1/2}$ gives a right Riemann sum bounded by a constant times the integral of $e^{-wx}/[(w+2v)\sqrt{v(w+v)}]$, of order $e^{-wx}/w$. This permits summing the limits.

## Limits

Formal vanishing gives no radius uniform in $L$. The resummation uses the free overlap alone. Neither the replica continuation nor a conjectured boundary mass is established by it. I did not check the Pauli-sector coefficients or fitted magnetic exponents.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open. Keep spatial coupling separate, expand crossing plaquettes and retain the full spatial covariance in the first winding coefficient. See winding-minors. Test any proposed tail estimate at time proportional to inverse lattice spacing and in the abelian model. The order survives that control case, so it cannot suffice.
