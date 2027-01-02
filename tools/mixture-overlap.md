---
name: Separating diagonal and cross-message testing costs
does: Give simultaneous communication and binary testing exponents when the test cannot depend on the message.
use_when: All sensor outputs commute but averaging the input first loses the structure of a low-rate codebook.
kind: bound
field: Quantum information
status: proved
checked: CHECKED the scalar mixture estimate, rate penalty and threshold signs.
source: https://arxiv.org/pdf/2612.36380v1#page=25 PDF pp. 25–26, Section on sensors without message knowledge, commuting-output achievability theorem
found: 2026-12-28
---

## Statement

**PROVED.** Fix a finite alphabet, distribution $P$, finite-dimensional receiver density matrices $\tau_x$ independent of the hypothesis, and mutually commuting sensor density matrices $\sigma_{i,x}$ ($i=0,1$) with $\operatorname{supp}\sigma_{0,x}\subseteq\operatorname{supp}\sigma_{1,x}$ on the support of $P$. Conditional outputs are products over a codeword and the hypothesis is fixed. Use bits. For $0\le R<S(\sum P(x)\tau_x)-\sum P(x) S(\tau_x)$ with von Neumann entropy $S$, and $r\ge0$, put
$$q_s(x,y)=\operatorname{Tr}\sigma_{0,x}^s\sigma_{1,y}^{1-s},\quad
m_s=\max\{E\log_2 q_s(X,X),\ R+\log_2 E q_s(X,Y)\},$$
where $X,Y$ are independent with law $P$, $0\le s<1$, and power zero means the support projection. With vanishing average decoding error at rate $R$, one message-independent sensor test per blocklength achieves in closure worst-message type-I exponent at least $r$ and type-II exponent at least $\sup_s(-sr-m_s)/(1-s)$, with a negative bound vacuous.

## Why it works

**CHECKED.** For an equiprobable code of size $M$, scalar subadditivity in a common eigenbasis bounds the overlap of the mixtures by $M^{-1}\sum_{a,b}\prod_j q_s(x_{aj},x_{bj})$. Retain typical words of an independent random code to control the diagonal by the geometric mean. Before trimming, the off-diagonal expectation is $(M-1)(E q_s(X,Y))^n$. Markov selection simultaneously bounds this, atypical fraction and decoding error (CITED random coding theorem). Losing a constant fraction costs no exponent. Threshold the two mixtures at likelihood ratio $2^{nt}$ with $t=-(r+m_s)/(1-s)$. The two log-error bounds per letter are $(1-s)t+m_s$ and $-st+m_s$ up to vanishing errors. Expurgate high-error messages for both tests while keeping the same test.

## Limits

The inequality on mixture powers uses a common basis. Noncommuting receiver states are allowed. This is an inner bound. At $r=0$ always declaring one gives zero type-II error, so the formula should not be read as a finite converse there. I did not revisit the general quantum converse.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. A common diagonalization of all boundary-conditioned transfer operators is missing. The cross term grows with the number of alternatives.
