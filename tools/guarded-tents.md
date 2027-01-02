---
name: A fixed residual block for an arbitrary row of signed tents
does: Encode a binary word in a real initial state and realize one signed disjoint tent per scan step with bounded weights.
use_when: A lower bound for tied networks needs many independently chosen local signs without separately trained layers.
kind: construction
field: Statistical learning theory
status: proved
checked: CHECKED here, decoding, the switch to amplification and the count of hidden units
source: https://arxiv.org/pdf/2612.36453 App. B.2, Lemma B.3, pp. 24–25
found: 2026-12-27
---

## Statement

PROVED. For $x\in[0,1]^d$, choose coordinate $k$, interval $[a,a+\ell]\subset[0,1]$, $\ell>0$, integer $T\ge8$, $L=\lceil\log_2 T\rceil$, $K=T-L$, $h=\ell/K$. Write $\psi(t)=t_+-2(t-h/2)_++(t-h)_+$. For any bits $b_1,\ldots,b_K$, $T$ repetitions of one map $z\mapsto z+B\,\mathrm{ReLU}(Az+c)+d_0$ of state dimension $d+5$, hidden width 17 and coefficients bounded by two can produce
$$2^L\sum_{j=1}^K(2b_j-1)\psi(x_k-a-(j-1)h).$$

## Why it works

PROVED construction. Preserve $x$. Start the other states $(p,c',b,e,v)$ at $(a,\sum_{j=2}^K(1+2b_j)4^{1-j},b_1,1,0)$. Using old states throughout, let $\chi(t)=t_+-(t-1)_+$, $E=\chi(4c')$, $D=\chi(4c'-2)$. Replace the first four by $(p+h,4c'-E-2D,D,E)$. Add to $v$
$$\psi(x_k-p+b-1)-\psi(x_k-p+e-b-1)+(v-2e)_+-(-v-2e)_+.$$

CHECKED. A nonempty code starts in $[1/4,1/2)$ or $[3/4,1)$, so $E$ tests nonemptiness and $D$ reads the top bit. The first two terms admit just the desired tent, followed by none after exhaustion. During scanning $|v|\le h/2$. After scanning the last two terms equal $v$, doubling the accumulator each step. Six hinges implement the tents. Represent $E,D$ by twice the differences of hinges at $2c'$ with offsets $(0,1/2)$ and $(1,3/2)$. Duplicate the latter pair for $-2D$. One hinge at $3c'/2$ gives the residual $3c'$ after doubling. Two copy $b,e$ for subtraction and two handle amplification. Total 17.

## Limits

Exact real states carry increasing precision. The construction does not grant linear independent choices with a fixed bit budget. I did not verify all rounded variants.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. Bounded parameter count alone would not control the complexity of a learned transfer approximation.
