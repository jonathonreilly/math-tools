---
name: A unique radix for a packed computation
does: Encode the first halt of a deterministic counter machine with exactly one complete arithmetic witness.
use_when: Packing the computation works but every larger block size also gives a valid witness.
kind: computation-to-proof
field: Diophantine representations
status: proved
checked: CHECKED by Codex by summing the state equations, bounding signed carries and checking both radix endpoints. The universal machine construction was not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-fold-Diophantine-representations-September-24-2026/paper.pdf §§6–7, bit containment and run encoding, Appendix B (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-fold-Diophantine-representations-September-24-2026/build/computation.tex#L115-L315)
found: 2026-12-28
---

## Statement

PROVED. Given single-witness polynomial graphs for powers with base at least two and binary bit containment $x\preceq y$ (every set bit of $x$ occurs in $y$), any fixed deterministic counter machine with $s$ states, increments, zero-test/otherwise-decrement, one sink halt and initial natural counters $d_j$ given by inputs or zero has a finite polynomial system over $\mathbb N$ with exactly one full witness if it halts, none otherwise. Use $C=1+s+\sum_jd_j$. Set
$$ B=2^w=4b>2C,\quad k\ge1,\quad H=B^k=BJ,\quad (B-1)M=H-1.$$
For state masks use $I_q\preceq M$, $\sum I_q=M$. At test states impose $Z_q,N_q\preceq I_q$, $Z_q+N_q=I_q$, $Z_q+V_q=M$. Arc masks $E_a$ are $I_q$ on increments, $Z_q,N_q$ on the respective test branches. Impose
$$I_q=[q=\mathrm{start}]+B\sum_{\mathrm{dest}(a)=q}E_a.$$
For every counter and an added clock require
$$R_j\preceq(2b-1)M,\quad R_j=\rho_jJ+\eta_j,\quad \eta_j<J,\quad
R_j=d_j+B(R_j-\rho_jJ+\Delta_j).$$
Here $\Delta_j$ sums increment masks minus decrement masks for that counter. A test of $j$ adds $R_j\preceq(B-1)V_q$. For the clock take $d_0=C$, $\Delta_0=M-J$, and require $b\le\rho_0$, $2\rho_0<B$.

## Why it works

CHECKED. No state sum carries since $2s<B$. Summation gives $M=1+B(M-I_{\rm halt})$, hence $I_{\rm halt}=J$. Each counter digit lies below $B/2$, so the signed discrepancy between the shifted update and the actual next digit has magnitude $<B$. Reduce modulo $B$ and strip successive digits to force zero discrepancies. A false decrement from zero is impossible. Thus $k=T+1$ for the actual halt time $T$ and $\rho_0=C+T$. Exactly one power of two lies in $(2(C+T),4(C+T)]$. All digits fit and all auxiliary values are forced, including for an immediate halt.

## Limits

Count inactive coordinates and comparison slacks too. The bit test in §6 enforces $x\le y$, takes base $2^{y+1}$ and reads the parity of digit $x$ in $(1+2^{y+1})^y$. No coefficient carries, and expanding modulo two proves the containment test. Nondeterministic runs can still produce distinct witnesses.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no analytic use. A canonical encoding of one finite computation does not certify a cutoff-uniform statement.
