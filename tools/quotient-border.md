---
name: Hadamard completion on a quotient
does: Repair a prescribed low-rank Fourier defect with two small balanced sign bases and a forced corner.
use_when: A prime order blocks compression but a slightly smaller abelian group has an even quotient.
kind: construction
field: Combinatorial design
status: proved
checked: Codex rederived the projection and corner identities, checked the small core by hand and tested all rows of all thirteen Appendix A matrices by exact integer arithmetic.
source: https://hexagonmath.org/pdf/2611.00637v1 §§2–3, equation (1), Theorem 5 and Example 6, pp. 5–8
found: 2026-12-22
---

## Statement

**PROVED** Let $G$ be finite abelian, $N\le G$, $Q=G/N$ of even order $q$, $m=4|G|$, $b=4(q-1)$ and $n=m+b$. Choose signs $a_i:G\to\{\pm1\}$ for $i=1,\dots,4$. Require
$$\sum_{i,x}a_i(x)a_i(x+s)=\begin{cases}-b&0\ne s\in N,\\4&s\notin N.\end{cases}$$
Write $A_i(x,y)=a_i(y-x)$ and $R f(x)=f(-x)$. Form
$$K=\begin{pmatrix} A_1&A_2R&A_3R&A_4R\\-A_2R&A_1&A_4^tR&-A_3^tR\\-A_3R&-A_4^tR&A_1&A_2^tR\\-A_4R&A_3^tR&-A_2^tR&A_1\end{pmatrix}.$$
Form $K_\beta$ identically on $Q$ from $\beta_i(c)=\sum_{x\in c}a_i(x)$. Choose $D_Q$ of size $4q\times b$ and $E_Q$ of size $b\times 4q$ with sign entries. Columns of the first and rows of the second must each be orthogonal within their own family, with zero sum in each of the four segments of length $q$. Test only
$$C=-E_Q K_\beta^t D_Q/(4q)\in\{\pm1\}^{b\times b}.$$
Pull back each segment by $G\to Q$ to get $D,E$. Then $H=\left(\begin{smallmatrix}C&E\\D&K\end{smallmatrix}\right)$ and $C$ are Hadamard. For this core the border conditions are necessary as well.

## Why it works

**CHECKED** Reflection transposes every convolution. Commutativity cancels the off-diagonal blocks of $KK^t$ and $K^tK$. Their defect from $nI$ is $mP$, where $P$ projects in each segment onto coset constants of mean zero (kernel $4q\,1_N-4$ for the defect). Both lifted bases span that range and have squared length $m$. Thus $DD^t=E^tE=mP$, $K$ preserves the range and $K^tK=bI$ there. Multiplication by $D$ in the off-diagonal equation forces $C=-EK^tD/m$, reducing to the small formula since each coset is repeated $|N|$ times. Hence $CD^t=-EK^t$, $CC^t=bI$. Conversely the two Gram equations force the same bases. At $G=Q=C_2^2$ use three one-plus words and one constant word. A nonzero shift gives two mismatches in each of the first three and none in the fourth, hence sum 4.

## Limits

No guarantee the corner has sign entries. Odd q has no balanced words. The width-four searches for 668 and 716 used a different construction. CHECKED [reconstruction from printed data](../work/anthropic/b01/matrices.py) and results. All 13,136,482 unordered pairs of distinct rows have Hamming distance half the order in their respective matrices. This is an independent integer check of the witnesses. I did not run the search or verify inequivalence.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use. A generic transfer kernel has no exact defect confined to quotient modes.
- Hadamard conjecture (2026-12-22) — PROVED for the exhibited wide borders. For new orders test the row sums and compressed corner before lifting. A failed frame excludes that table only.
