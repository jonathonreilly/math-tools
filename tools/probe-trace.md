---
name: Bounding a trace defect from trial vectors and a complement
does: Use a shorter-time purity bound to certify near rank one with a finite matrix and a single uniform bound on the orthogonal complement.
use_when: A ground state is unknown and the dimension can grow without bound as a cutoff is removed.
kind: decay-and-gaps
field: Positive transfer operators
status: conditional
checked: CHECKED by Codex as a separate conditional derivation. The manuscript inspired the split and makes no such trace claim. The Wilson inputs are open.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Stable-Self-Similar-Blowup-for-a-Supercritical-Defocusing-Schrodinger-Equation-on-the-Torus-September-24-2026/paper.pdf §5.4 (observation idea only). CHECKED derivation here and in ../work/transfer.md, one-anchor argument
found: 2026-12-22
---

## Statement

**CHECKED · Derived here.** Let $F\ge0$ be nonzero, self-adjoint and trace class on a Hilbert space. Let $P$ be a finite-rank orthogonal projection, $Q=I-P$, $C=PF^2P|_{\operatorname{ran}P}$, $a=\lambda_{\max}(C)>0$. With natural logarithms assume

$$
 t=\log\frac{(\operatorname{Tr}F)^2}{\operatorname{Tr}F^2}\le s .
$$

Set $V=\operatorname{tr}(C)/a-1$ and $q=\|QFQ\|/\sqrt a$. For any $h\ge0$,

$$
 V+q e^{s/2}\sqrt{1+h}\le h
 \quad\Longrightarrow\quad
 \frac{\operatorname{Tr}F^2}{a}-1\le h,\qquad
 \log\frac{(\operatorname{Tr}F^2)^2}{\operatorname{Tr}F^4}
       \le 2\log(1+h)\le2h .
$$

The top of the full operator is never needed. For a generating list of probes with column map $W$, calculate $C$ in an orthonormal basis of its span, equivalently use the nonzero-support part of $(W^*W)^{\dagger/2} W^*F^2 W(W^*W)^{\dagger/2}$, where the symbol denotes the square root of the pseudoinverse.

## Why it works

**CHECKED** Put $K=F/\sqrt a$ and $r=\operatorname{Tr}K^2-1$. Then $r\ge V\ge0$ and $\operatorname{Tr}K=e^{t/2}\sqrt{1+r}$. There is no assumption that $P$ commutes with $K$. Factor $QK$ through $K^{1/2}$ to obtain

$$
 q^2\le r-V=\|QK\|_{\rm HS}^2
 \le \|QK^{1/2}\|^2\|K^{1/2}\|_{\rm HS}^2
 =q\operatorname{Tr}K .
$$

The function $(r-V)/\sqrt{1+r}$ has positive derivative for $r\ge V$. The test at $h$ gives $r\le h$. [Trial.lean](../work/openai/b11/Trial.lean) checks the same implication after squaring and clearing denominators with $b=q^2e^s$. Take a unit eigenvector $w$ of $C$ for $a$. Then $\langle w,K^2w\rangle=1$, so $\operatorname{Tr}K^4\ge\|K^2w\|^2\ge1$. This proves the log bound. The [observation transfer](observation-transfer.md) argument motivates the separation of observed and omitted modes.

**CHECKED · Obtaining the input.** For a four-dimensional box at fixed coupling, suppose doubling any one axis uses traces of powers of a common positive transfer with its other three sides fixed. Set $\Phi(D)=16\log Z(D^4)-\log Z((2D)^4)$. For even $D\ge6$ assume $\Phi(D/2)\le S$. With $j$ sides already doubled to $2D$ and the rest $D$, double a remaining side next. For that shape take $F=T^{D/2}$ and $s=3^j S$, $j=0,1,2,3$.

Indeed the accumulated cost from the half cube is $d_j=2^{4+j}\log Z((D/2)^4)-\log Z_j$. Reach this shape with the time doubling last. The earlier costs are nonnegative, so $t_j\le d_j$. The next defect $\delta_j$ is at most $t_j$ since $(\operatorname{Tr}F^2)^3\le(\operatorname{Tr}F)^2\operatorname{Tr}F^4$ by Hölder. Thus $d_{j+1}=2d_j+\delta_j\le3d_j$ and $d_0\le S$. The desired sum is $\Phi(D)=8\delta_0+4\delta_1+2\delta_2+\delta_3$.

## Limits

**CHECKED** A finite spectrum with one observed eigenvalue one and $N$ unseen eigenvalues $N^{-1/2}$ has $V=0$, $q\to0$, $r=1$. Here $t$ diverges. With a finite but large $s$ the exponential factor makes a fixed list expensive. If along one common sequence of cutoffs, increasing probe spaces have $\lim_m\limsup_k q_{k,m}=0$ and $\limsup_m\limsup_k V_{k,m}<h$ for fixed $s$, the test succeeds for a fixed sufficiently large list and all sufficiently late cutoffs. Strict slack is needed for that conclusion. No claim that such probes exist is implicit.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, worth testing.** Use $h=1/3000$ for each rectangle. Then $2h(8+4+2+1)=1/100$. Test the chosen space against an odd electric-flux state when all probes are even. Any unit $u$ outside the space with $\langle u,Fu\rangle/\sqrt a>(h-V)e^{-s/2}/\sqrt{1+h}$ rejects the test. A finite anchor on a matched half box, control of all omitted modes and a small visible ratio are separate obligations. The argument applies equally to a positive U(1) transfer. It supplies no nonabelian estimate by itself.
