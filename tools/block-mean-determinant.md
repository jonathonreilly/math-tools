---
name: A block determinant minimized at the geometric mean
does: Bound a mixed determinant of two positive matrices by evaluating its diagonal version at their geometric mean.
use_when: A Schur complement contains cross terms from two different block decompositions.
kind: comparison
field: Matrix inequalities
status: proved
checked: CHECKED the two-dimensional determinant cancellation and the stationary deformation by hand. No independent replay of the entire variational proof or quantum application.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-crossing/bell-crossing.pdf §9.1 Lemma 9.2, pp. 33–35
found: 2026-12-28
---

## Statement

PROVED. For positive definite complex $4\times4$ matrices $E,F$ in $2+2$ blocks, put $U=(E+F)/2,\ B=(E-F)/2,\ P=U_{11}$ and
$Q=U_{22}+U_{12}^*P^{-1}U_{12}-B_{12}^*P^{-1}B_{12}$.
Then $Q>0$ and $D(E,F)=\det P\det Q\ge D(G,G)$, where $G=E^{1/2}(E^{-1/2}FE^{-1/2})^{1/2}E^{1/2}$.

## Why it works

PROVED. Positivity follows from the Schur complement after flipping the sign of the second block in $F$. Minimize over $E'=E-\epsilon I,F'=F-\epsilon I>0$ with $E'\#F'\succeq G_*$ fixed as a lower bound. A sublevel bounds $P,Q$ above and below by the shift, and $Q\succeq\epsilon I+U_{12}^*P^{-1}U_{12}+\epsilon B_{12}^*P^{-2}B_{12}$ bounds both cross blocks. The geometric mean constraint prevents singular limits by $(v^*G_*v)^2\le(v^*E'v)(v^*F'v)$. Normalize $P=Q=I$ by common block congruence. Set $m=U_{12}, b=B_{12}, V_{11}=I-mm^*+bb^*, V_{12}=m,V_{22}=I$, with Hermitian completion. First variation is $\operatorname{Tr}V\,dU-2\Re\operatorname{Tr}b^*db$. Positive variations of each input imply $I-2mm^*\succeq0$ by averaging the two Schur complements.

CHECKED key cancellation. Set $S=I-2mm^*+bb^*, T=I-2m^*m+b^*b$, $\tau=\operatorname{Tr}S=\operatorname{Tr}T$, $\Delta=m^*b-b^*m,\ \Gamma=mb^*-bm^*$. In their respective eigenbases $s_i,t_j$ of $S,T$, set $q=\sum |b_{ij}|^2/(s_i+t_j)\le1$ by $1/(s+t)\le(1/s+1/t)/4$ and $bb^*\preceq S,b^*b\preceq T$ (zero rows omitted). Write subscript 0 for traceless part. Expansion gives $d=\det S-\det T=\|\Delta_0\|_F^2-\|\Gamma_0\|_F^2=-\sum(s_i-t_j)|b_{ij}|^2$. Since $(s_i-t_j)(\tau-s_i-t_j)=d$, $\sum(s_i-t_j)|b_{ij}|^2/(s_i+t_j)=(q-1)d/\tau$. In (42), minimizing $|b_{ij}+z|^2+(s_i/t_j)|b_{ij}-z|^2$ and retaining the skew residual $2\|\Delta_0\|_F^2/\tau$ thus gives $\operatorname{Tr}(VBU^{-1}B)-2\|b\|_F^2\ge2(q\|\Delta_0\|_F^2+(1-q)\|\Gamma_0\|_F^2)/\tau$.

PROVED conclusion. Write shifted inputs as congruences of $\exp(\pm H)$ by the square root of their mean. Move $H$ to $H+t\tanh H$, preserving that mean. At zero $\dot B=B,\dot U=B(U-J)^{-1}B$ with $J$ the transformed positive shift. Stationarity and (42) force $VB=0$, then $b=0$ and $B=0$. On the diagonal the variation is positive for positive increments. Take $G_*=G$ and let the shift vanish.

## Limits

ARGUED. Equal traces turn eigenvalue differences into a single determinant difference specifically in size two. No dimension-free estimate follows.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested. A two-channel SU(2) truncation may fit the block sizes. Reject if the retained Schur complement changes when discarded representations are included. No uniform control of this error is supplied.
