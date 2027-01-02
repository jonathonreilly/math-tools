"""Independent checks of two moments, with no external code or data."""
from math import pi,sin,cos,exp,sinh,sqrt,fsum
def integrate(beta,h,z,n=2048):
    a=[]; b=[]; c=[]
    for j in range(1,n):
        ang=j*pi/n
        t=cos(ang); r=sin(ang)
        x=sqrt(beta*z)*r
        v=r*r*exp(beta*h*t)*(sinh(x)/x if x else 1.0)
        a.append(v); b.append(v*t); c.append(v*t*t)
    return 2*fsum(a)/n,fsum(b)/fsum(a),fsum(c)/fsum(a)
def spherical(beta,h,z):
    # Uniform S^3 first-coordinate moment 2m = Catalan(m)/4^m.
    # Differentiate the radial power series in beta*h, holding transverse tilt fixed.
    x=beta*h; y=x*x+beta*z
    def deriv(k):
        term=[1.0,1/8,1/96][k]
        terms=[term]
        for m in range(1,1025):
            term*=y/(4*m*(m+1+k))
            terms.append(term)
        return fsum(terms)
    a,b,c=[deriv(k) for k in (0,1,2)]
    return a,2*x*b/a,(2*b+4*x*x*c)/a
for args in [(1,0,0),(1,4,0),(1,4,4),(0.25,-2,1),(8,0,16),(16,4,2),(80,5,1),(40,4,160)]:
    a,b=integrate(*args),spherical(*args)
    err=abs(a[0]/b[0]-1),abs(a[1]-b[1]),abs(a[2]-b[2])
    print('beta h z',*args,'errors for normalizer (relative), E[T], E[T^2] (absolute)',*err)
    assert max(err)<1e-11
