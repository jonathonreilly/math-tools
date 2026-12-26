"""Direct SVD with a finite group cubature, independent of the Fourier bound."""
import os
for key in ("VECLIB_MAXIMUM_THREADS", "OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS",
            "MKL_NUM_THREADS", "NUMEXPR_NUM_THREADS", "BLIS_NUM_THREADS"):
    os.environ[key] = "1"
from itertools import product
import numpy as np

# Twelve representatives of binary tetrahedral rotations modulo the center.
# The signs of the lifts disappear in coefficient inner products.
points = np.vstack((np.eye(4), np.array([(1,*s) for s in product((-1,1), repeat=3)])/2))
I = np.eye(2,dtype=complex)
X = np.array([[0,1j],[1j,0]])
Y = np.array([[0,1],[-1,0]],dtype=complex)
Z = X @ Y
def fundamental(q):
    return sum(x*e for x,e in zip(q,(I,X,Y,Z)))
def adjoint(q):
    v = fundamental(q)
    return np.array([[np.trace(a.conj().T @ v @ b @ v.conj().T)/2
                     for b in (X,Y,Z)] for a in (X,Y,Z)])

for rep in (fundamental,adjoint):
    mats = np.stack(list(map(rep,points)))
    n,d,_ = mats.shape
    t = np.array([1,2,3,4])/np.sqrt(30)
    shift = rep(t)
    # rows indexed by both even positions, columns by both odd positions.
    kernel = np.trace(mats[None,None,:,None] @ mats[:,None,None,None] @
                      mats[None,None,None,:] @ mats[None,:,None,None] @ shift,
                      axis1=-2,axis2=-1).reshape(n*n,n*n)
    s = np.linalg.svd(kernel/n**2,compute_uv=False)
    assert np.allclose(s[:d**4],1/d**2,atol=1e-12,rtol=0)
    assert np.max(s[d**4:])<1e-12
    print("d",d,"two groups | nonzero values",int((s>1e-12).sum()),
          "norm",format(s[0],".12g"),"HS squared",format(s@s,".12g"))
    p = np.linspace(.75,1.25,n)/n
    matrix = np.sqrt(np.kron(p,p[::-1]))[:,None]*kernel*np.sqrt(np.kron(p[::-1],p))[None,:]
    s = np.linalg.svd(matrix,compute_uv=False)
    bound = (5/(4*d))**2
    assert s[0] <= bound+1e-12
    residual = np.cumsum((s*s)[::-1])[::-1]
    assert all((s@s-residual[r])<=r*bound**2+1e-12 for r in range(len(s)))
    print("d",d,"tilted cubature | norm",format(s[0],".12g"),
          "bound",format(bound,".12g"),"all truncated SVD ranks checked")
