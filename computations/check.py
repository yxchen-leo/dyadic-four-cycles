"""Exact finite tests of the placements, the bit packing and the cut calculations."""
from fractions import Fraction as F
from itertools import product


def line_bound(m, r):
    return max(F(m) - F(m + r * (ell**2 // 2), ell)
               for ell in range(1, (m + r - 1) // r + 1))


def line_search(m, r):
    # The vertex argument in the paper reduces to these finite denominators.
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
        first = [0] * (m - r * (ell - 1))
        first.extend(h for h in range(1, ell) for _ in range(r))
        x = first + [ell - a for a in first]
        assert len(x) == 2 * m
        step = max(abs(a - x[i - j]) for i, a in enumerate(x) for j in range(1, r + 1))
        demand = sum(abs(a - x[i + m]) for i, a in enumerate(first))
        assert step == 1 and demand == ell * m - r * (ell**2 // 2)
    # Each edge of a given length meets that many of the m semicircle cuts.
    for h in range(1, r + 1):
        for i in range(2 * m):
            cuts = sum(((i - j) % (2 * m) < m) != ((i + h - j) % (2 * m) < m)
                       for j in range(m))
            assert cuts == h


def prefix_and_suffix(part, d, f):
    return part >> (d - f), part % (1 << (d - f))


def construction(n, u):
    v = n - u
    # Relabel cyclically so that the smaller width is v.
    u, v = max(u, v), min(u, v)
    h, d = v, 2 * u
    P = n + d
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


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled")
    line_count = sum(line_search(m, r) for m in range(2, 6) for r in range(1, m + 1))
    for m in range(2, 22):
        for r in range(1, m + 1):
            placement(m, r)
    assert line_bound(9, 1) == F(24, 5)
    assert 36 * (24 * 200 + 12) <= 2**200 and 4812**2 < 2**25
    count = sum(construction(n, u) for n in range(1, 4) for u in range(n + 1))
    print(f"Normalized line configurations tested {line_count} for 2 <= m <= 5")
    print("Plateau constructions and cut counts checked through 42 vertices")
    print(f"Exact modular packing tests {count}, all splits and prefixes for N=1,2,3")
