"""Reproduce the two rational interval checks and the local table with integers."""
from fractions import Fraction as F


def log_bounds(n, count=128):
    """Bounds for log((n+1)/(n-1)) from the atanh series."""
    lower = sum(F(2, k * n**k) for k in range(1, 2 * count, 2))
    tail = F(2, n**(2 * count + 1)) / (1 - F(1, n*n))
    return lower, lower + tail


def verify(p, q, u, v, target):
    r, s = p + u, q + v
    sign = p*v - q*u
    assert abs(sign) == 1 and (p+q) % 3 and (r+s) % 3 == 0
    assert 1024 <= p and 6*p+17+target < r < p*p
    assert F(19, 12) < min(F(p, q), F(u, v)) < max(F(p, q), F(u, v)) < F(8, 5)
    lo2, hi2 = log_bounds(3)
    lo3, hi3 = log_bounds(2, 220)
    for x in (lo2, hi2):
        for y in (lo3, hi3):
            assert sign * (u*x - v*y) < 0
            assert F(1, 2) < s * sign * (r*x - s*y) < 2
    print(f"Interval OK. Any rational density has denominator > 2^({target}).")


def difference(r, s, i, j):
    """Direct enumeration at a small resonant slope, including both ties."""
    w = s * (r+i) + r*j
    lower, upper = (r+i, j), (i, s+j)
    board = [(x, y) for x in range(w//s + 1) for y in range(w//r + 1)
             if s*x + r*y <= w]
    assert {pt for pt in board if s*pt[0]+r*pt[1] == w} == {lower, upper}

    def cost(excluded):
        points = set(board) - set(excluded)
        rows = [sum(y == k for x, y in points) for k in range(4)]
        d = [a-b for a, b in zip(rows, rows[1:])]
        c = [sum((x-y) % 3 == k for x, y in points) for k in range(3)]
        if d[0] == 2:
            c[(rows[0]-1) % 3] -= 1
        if d == [1, 2, 2]:
            c[rows[0] % 3] -= 1
        return min(c)

    return cost([]) + cost([lower, upper]) - cost([upper]) - cost([lower])


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so assertions are active.")
    verify(217976794617, 137528045312, 1193652440098, 753110839881, 10**11)
    verify(2457612485764860659689096693368334799470374920545,
           1550580840017760484596044169668976645517675504708,
           45173046105403400676705289194633962382913581355447,
           28501018847354252707686303092101337128713039628155, 10**49)
    for r, s, expected in [(46, 29, 236), (35, 22, -318)]:
        assert F(19, 12) < F(r, s) < F(8, 5) and (r+s) % 3 == 0
        score = sum(difference(r, s, i, j) * 2**(4-i) * 3**(4-j)
                    for i in range(5) for j in range(5))
        assert score == expected, (r, s, score)
        print(f"Window OK for r = {r}, s = {s}, score = {score}.")
