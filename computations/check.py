"""Exact finite tests of the placements, the bit packing and the cut calculations."""
from fractions import Fraction as F
from itertools import product
from math import factorial, isqrt


def line_bound(m, r):
    return max(F(m) - F(m + r * (ell**2 // 2), ell)
               for ell in range(1, (m + r - 1) // r + 1))


def line_search(m, r):
    # Sample a finite grid independently of the proof for real positions.
    # Rotations allow one occurrence of the minimum to be fixed at vertex 0.
    total = 0
    best = None
    for ell in range(1, (m + r - 1) // r + 1):
        def extend(xs):
            nonlocal total, best
            if len(xs) < 2 * m:
                for y in range(ell + 1):
                    if all(abs(x - y) <= 1 for x in xs[-r:]):
                        extend(xs + (y,))
                return
            if max(xs) != ell:
                return
            if any(abs(xs[k] - xs[k - h]) > 1 for k in range(r) for h in range(k + 1, r + 1)):
                return
            total += 1
            dist = sum(abs(xs[i] - xs[i + m]) for i in range(m))
            score = F(dist - m, ell)
            if best is None or score > best:
                best = score
        extend((0,))
    assert best == line_bound(m, r), (m, r, best)
    return total


def placement(m, r):
    for ell in range(1, (m + r - 1) // r + 1):
        first = [min(ell, (i+r-1)//r) for i in range(m)]
        x = first + [ell - a for a in first]
        assert len(x) == 2 * m
        step = max(abs(a - x[i - j]) for i, a in enumerate(x) for j in range(1, r + 1))
        demand = sum(abs(a - x[i + m]) for i, a in enumerate(first))
        assert step == 1 and demand == ell * m - r * (ell**2 // 2)
    k = isqrt((m-1) // (2*r))
    assert 2*r*k*k < m <= 2*r*(k+1)**2
    ell = 2*k+1
    assert 1 <= ell <= (m+r-1)//r
    assert line_bound(m, r) == m - F(m + r*(ell**2//2), ell)
    # Each edge of a given length meets that many of the m semicircle cuts.
    for h in range(1, r + 1):
        for i in range(2 * m):
            cuts = sum(((i - j) % (2 * m) < m) != ((i + h - j) % (2 * m) < m)
                       for j in range(m))
            assert cuts == h


def prefix_and_suffix(part, d, f):
    return part >> (d - f), part % (1 << (d - f))


def construction(n, u, v, precision=None):
    assert min(n, u, v) >= 0 and 2 * min(u, v) <= n
    # Relabel cyclically so that the smaller width is v.
    u, v = max(u, v), min(u, v)
    h, d = v, 2 * (n - v)
    P = n + d if precision is None else precision
    assert P >= 1
    alphabet = range(2**n)
    count = 0
    mask = 2**h - 1
    # Count the four-index contractions of the two local path tests.
    path = {}
    for x, z in product(alphabet, repeat=2):
        path[x, z] = sum(
            int(a == (x & mask) and g == ((x >> h) & mask)) *
            int(a == b) *
            int(b == (z & mask) and c == ((z >> h) & mask)) *
            int(c == g)
            for a, b, c, g in product(range(2**u), range(2**v), range(2**u), range(2**v)))
        assert path[x, z] == int(x % 2**(2 * h) == z % 2**(2 * h))
    for f in range(d + 1):
        for x, y, z, w in product(alphabet, repeat=4):
            # The four local bit contributions occupy disjoint positions on each side.
            parts = ((x >> (2 * h)) << n, y, (z >> (2 * h)) << n, w)
            (a, i), (b, j), (c, k), (e, l) = [prefix_and_suffix(t, d, f) for t in parts]
            for index in (i, j, k, l):
                assert 0 <= index <= 2**(d - f) - 1
            left, right = a | b, c | e
            assert a & b == c & e == 0
            # A matching prefix selects exactly one of 2**f terms.
            if left == right and path[x, z]:
                value = F(2**(P*i), 2) * 2**(P*j) * F(1, 2**(P*k)) * F(1, 2**(P*l))
            else:
                value = F(0)
            target = F(int(x == z and y == w), 2)
            difference = (value - target) % 1
            assert min(difference, 1 - difference) <= F(1, 2**P)
            assert f != d or value == target
            count += 1
    return count



def arctan_interval(inv):
    # For x = 1/inv in (0,1) successive partial sums bracket arctan(x).
    x = F(1, inv)
    low = sum((-1)**j * x**(2*j+1)/(2*j+1) for j in range(12))
    return low, low + x**25/25


def sin_partial(x, n):
    assert 0 < x < 1
    return sum((-1)**j * x**(2*j+1)/factorial(2*j+1) for j in range(n))


def pi_interval():
    # Machin's identity and alternating series, with rational endpoints.
    a, b = arctan_interval(5)
    c, d = arctan_interval(239)
    pi_low, pi_high = 16*a - 4*d, 16*b - 4*c
    assert 3 < pi_low < pi_high < 4
    return pi_low, pi_high


def transition(r):
    """Check each integer in the transition range by rational enclosures."""
    a, b = pi_interval()
    first = None
    for m in range(8*r, 9*r + 1):
        lo, hi = a/(2*m), b/(2*m)
        assert 0 < lo <= r*lo < r*hi < 1
        # On [0,1] sine is increasing, and these alternating sums enclose it.
        low = (1-sin_partial(r*hi, 9))/sin_partial(hi, 9)
        high = (1-sin_partial(r*lo, 8))/sin_partial(lo, 8)
        assert 0 < low < high
        best = line_bound(m, r)
        assert best == F(4*m-12*r, 5)
        if high < best:
            if first is None:
                first = m
        else:
            assert first is None and best < low
    assert first is not None and 8*r < first <= 9*r
    return first


def decimal_check():
    pi_low, pi_high = pi_interval()
    # (m, optimal denominator, regular coefficient, line coefficient).
    rows = [(2, 1, '0.4142', '0'), (4, 3, '1.6131', '1.3333'),
            (9, 5, '4.7588', '4.8000'), (10, 5, '5.3925', '5.6000'),
            (20, 7, '11.7455', '13.7143')]
    half_unit = F(1, 20000)
    for m, ell, reg, line in rows:
        lo = sin_partial(pi_low/(2*m), 8)
        hi = sin_partial(pi_high/(2*m), 9)
        assert 0 < lo < hi < 1
        assert F(reg)-half_unit < 1/hi-1 < 1/lo-1 < F(reg)+half_unit
        best = line_bound(m, 1)
        assert best == m - F(m + ell**2 // 2, ell)
        assert abs(best-F(line)) < half_unit
    x = (0, 1, 2, 3, 4, 5, 5, 5, 5)
    full = x + tuple(5-a for a in x)
    assert sum(abs(a-b) for a, b in zip(x, full[9:])) == 33
    assert max(abs(a-full[i-1]) for i, a in enumerate(full)) == 1


def thresholds():
    # The square at N=200. Check the lower estimate and increments.
    n = 200
    assert F(7, 5)**2 < 2 < F(3, 2)**2
    assert F(n, 28*n + 8) >= F(1, 32) and F(12, 1024) < F(1, 64)
    assert F(2*n, 5) - 30 >= F(n, 4)
    t = 24*n + 12
    assert 36*t <= 2**n and t*t < 2**25
    assert t + 24 < 2*t and F(3, n) < F(3, 20)
    # In Proposition 5.1, (N/2+3)*18*2^(-N/2) decreases from N=24.
    n = 24
    assert 18*(n + 6) < 2**(n//2) and (n + 7)**2 < 2*(n + 6)**2


def fixed_graph(m, r):
    assert 1 <= r < m and m % r == 0
    # Each of r disjoint cycles carries one chosen antipodal pair.
    edges = set()
    for k in range(r):
        xs = [(k + j*r) % (2*m) for j in range(2*m//r)]
        assert len(set(xs)) == 2*m//r and xs[m//r] == k+m
        for j, x in enumerate(xs):
            e = tuple(sorted((x, xs[j-1])))
            assert e not in edges
            edges.add(e)
    assert len(edges) == 2*m


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled")
    line_count = sum(line_search(m, r) for m in range(2, 6) for r in range(1, m + 1))
    for m in range(2, 22):
        for r in range(1, m + 1):
            placement(m, r)
    assert line_bound(9, 1) == F(24, 5)
    decimal_check()
    cutoffs = [transition(r) for r in range(1, 21)]
    assert cutoffs[0] == 9
    print("First strict line advantage for r = 1 to 20 (pairs)", *cutoffs)
    thresholds()
    for m in range(2, 22):
        for r in range(1, m):
            if m % r == 0:
                fixed_graph(m, r)
    print("Five placement rows enclosed by rationals, N=200 and N=24 checks passed")
    print("Fixed step cycles checked for every proper divisor through 42 vertices")
    count = sum(construction(n, u, n - u) for n in range(1, 4) for u in range(n + 1))
    print(f"Normalized line configurations tested {line_count} for 2 <= m <= 5")
    print("Plateau constructions and cut counts checked through 42 vertices")
    print(f"Exact modular packing tests {count}, all splits and prefixes for N=1,2,3")
    # Cover a singleton alphabet, both sides of u+v=N and unused capacity.
    cases = [(0, 0, 1), (1, 0, 0), (2, 1, 2), (3, 1, 1), (3, 4, 1)]
    independent = sum(construction(n, u, v, P) for n, u, v in cases for P in (1, 5))
    print(f"Independent input lengths, exact rational tests {independent}, P=1 and P=5")
