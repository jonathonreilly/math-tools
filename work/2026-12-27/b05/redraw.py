"""Floating checks on the decoupled sheets only. No special function library."""
from math import cos, exp, expm1, fsum, log, log1p, pi, sin

def class_grid(m):
    # Composite Simpson with the endpoint weights zero under class Haar.
    return [(pi*i/m, (4 if i%2 else 2)*2/(3*m)*sin(pi*i/m)**2)
            for i in range(1, m)]

def spectrum(d):
    raw = [(x, w, cos(x)) for x, w in class_grid(2048)]
    target = exp(-2*log(d)/d**2)
    lo, hi = 0., d*d
    for _ in range(48):
        b = (lo+hi)/2
        mass = [w*exp(b*(y-1)) for _, w, y in raw]
        z = fsum(mass)
        if fsum(w*y for w, (_, _, y) in zip(mass, raw)) < target*z:
            lo = b
        else:
            hi = b
    spectrum = [1.] + [(fsum(w*sin(j*x)/sin(x) for w, (x, _, _) in zip(mass, raw))/(j*z))**(d*d//2)
                       for j in range(2, 11)]
    assert abs(d*spectrum[1]-1) < 1e-10
    return b, spectrum

def inner(x, y, w):
    return fsum(a*b*c for a,b,c in zip(x,y,w))

print('Zero transverse couplings. Simpson grid 2048, 10 characters, endpoint grid 48.')
print('D beta cube_defect B log(1+chi2[3])*D^2 log(1+chi2[D]) retained_log(1+chi2)')
for d in [16, 32, 64, 128, 256]:
    n = d*d
    beta, a = spectrum(d)
    raw = class_grid(48)
    w = [m for _, m in raw]
    chi = [[sin(j*x)/sin(x) for j in range(1, len(a)+1)] for x,_ in raw]
    kernel = [[inner(x,y,a) for y in chi] for x in chi]
    assert min(map(min, kernel))>0
    row = [inner(k,k,w) for k in kernel]
    z = fsum(p*q for p,q in zip(w,row))
    mu = [p*q/z for p,q in zip(w,row)]
    r = [[z*t*t/(row[i]*row[j])-1 for j,t in enumerate(k)] for i,k in enumerate(kernel)]
    assert max(abs(fsum(p*q for p,q in zip(k,mu))) for k in r)<1e-12
    # Square the conditional likelihood Gram and compare to the fourth trace.
    b = fsum(inner(x,y,w)**2*w[i]*w[j] for i,x in enumerate(kernel)
             for j,y in enumerate(kernel))/z**2
    assert abs(b - fsum(t**4 for t in a)/fsum(t**2 for t in a)**2)<5e-14
    defect = n*(16*log(z)-4*log(fsum(t**8 for t in a)))
    gram = [(inner(x,y,mu), mu[i]*mu[j]) for i,x in enumerate(r) for j,y in enumerate(r)]
    def log_moment(m):
        return n*log1p(fsum(p*(expm1(m*log1p(v))-m*v) for v,p in gram))
    retained = n*log1p(fsum(p*inner(x,x,mu) for x,p in zip(r,mu)))
    print(d,*('%.9g'%v for v in (beta,defect,b**n,log_moment(3)*n,log_moment(d),retained)))
