"""Independent finite numerical diagnostic by direct quaternion multiplication."""
import numpy as np


def product(p, q):
    a, b, c, d = p
    e, f, g, h = q
    return (
        a*e-b*f-c*g-d*h, a*f+b*e+c*h-d*g,
        a*g-b*h+c*e+d*f, a*h+b*g-c*f+d*e,
    )


def inverse(p):
    return (p[0], -p[1], -p[2], -p[3])


def integrate():
    # Second-kind Chebyshev quadrature integrates the two Haar scalar parts.
    angles = np.pi*np.arange(1, 97)/97
    t, r = np.cos(angles), np.sin(angles)
    z, w = np.polynomial.legendre.leggauss(26)
    x, a = t[:, None, None], r[:, None, None]
    y, b = t[None, :, None], r[None, :, None]
    u = (x, a, 0., 0.)
    v = (y, b*z, b*np.sqrt(1.-z*z), 0.)
    word = product(product(u, v), product(inverse(u), inverse(v)))
    norm_error = np.max(np.abs(sum(c*c for c in word) - 1.))
    assert norm_error < 1.e-12
    print("maximum norm-squared error", "%.3g" % norm_error)
    # Real part of the actual commutator, followed by the character recurrence.
    h = word[0]
    weights = {}
    for k in (0, 4, 24, 64):
        p = r*r * np.exp(k*(t-1.))
        p /= p.sum()
        weights[k] = p[:, None, None]*p[None, :, None]*(w/2.)
    print("dimension    scalar multipliers for equal tilts 0, 4, 24, 64")
    old, char = 1., 2*h
    err = 0.
    for d in range(2, 21):
        row = []
        for k, grid in weights.items():
            value = np.sum(grid*(char/d))
            K = k + 4.
            ceiling = min(1-12/(5*K*K), 1-min(1., (d/K)**2)/220, 4*np.sqrt(K/d))
            assert abs(value) <= ceiling+1.e-12
            if k == 0:
                err = max(err, abs(value-1./d**2))
            row.append("%.10f" % value)
        print("%2d" % d, *row)
        old, char = char, 2*h*char-old
    print("maximum absolute error against the Haar formula", "%.3g" % err)
    assert err < 1.e-12


if __name__ == "__main__":
    integrate()
