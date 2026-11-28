"""Exact illustrative checks for the explicit parameter and four phase probes."""
from fractions import Fraction as F
from itertools import product


def add(z, w):
    return (z[0] + w[0], z[1] + w[1])


def times(z, w):
    return (z[0]*w[0] - z[1]*w[1], z[0]*w[1] + z[1]*w[0])


def conj(z):
    return (z[0], -z[1])


def neg(z):
    return (-z[0], -z[1])


def quadratic(a, b, c, d, phase):
    # u=(2,phase)/sqrt(5); compute 5 times <Tu,u>.
    v0 = add(times(a,(2,0)), times(b,phase))
    v1 = add(times(c,(2,0)), times(d,phase))
    return add(times(v0,(2,0)), times(v1,conj(phase)))


def run():
    # Homogeneous normalized squares require no floating point.
    s2, alpha2 = F(1,5), F(4,5)
    b = F(2,5)
    assert b*b == s2*alpha2
    assert alpha2-s2 == F(3,5)
    assert 1/(6+1/b) == F(2,17) < b < F(1,2)
    z = alpha2-s2
    assert 1-z*z == 4*b*b
    # Test polarizations including complex asymmetric off-diagonal entries.
    alphabet = [(0,0), (1,0), (0,1), (-1,2)]
    count=0
    for a,b0,c,d in product(alphabet,repeat=4):
        real_pair = add(quadratic(a,b0,c,d,(1,0)),neg(quadratic(a,b0,c,d,(-1,0))))
        imag_pair = add(quadratic(a,b0,c,d,(0,1)),neg(quadratic(a,b0,c,d,(0,-1))))
        assert real_pair == times((4,0),add(b0,c))
        assert imag_pair == times((0,4),add(b0,neg(c)))
        count+=1
    print(f"Explicit parameter, Bloch latitude and {count} Gaussian-integer matrix controls passed.")
    print("These finite checks illustrate the analytic proof.")


if __name__ == "__main__":
    run()
