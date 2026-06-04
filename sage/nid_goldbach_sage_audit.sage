# NID / HELIX Goldbach finite engine audit
# Sage script
# Run with:
#   sage sage/nid_goldbach_sage_audit.sage

from sage.all import Integer, is_prime, primes, sqrt, floor

OPEN30 = set([1, 7, 11, 13, 17, 19, 23, 29])


def nid_road(C):
    # g = 0, 1, ..., C-2
    return range(0, max(0, int(C - 1)))


def is_open30(n):
    return int(n % 30) in OPEN30


def active_doors(C):
    C = Integer(C)
    return [Integer(g) for g in nid_road(C) if is_open30(C - g) and is_open30(C + g)]


def blockers(C):
    C = Integer(C)
    ceiling = Integer(floor(sqrt(2 * C)))
    return [Integer(p) for p in primes(7, ceiling + 1)]


def is_wall_lane(g, C, p):
    C = Integer(C); g = Integer(g); p = Integer(p)
    return (g - C) % p == 0 or (g + C) % p == 0


def blocker_wall(C, p, G=None):
    if G is None:
        G = active_doors(C)
    return set([g for g in G if is_wall_lane(g, C, p)])


def total_blocker_wall(C, G=None, P=None):
    if G is None:
        G = active_doors(C)
    if P is None:
        P = blockers(C)
    K = set()
    walls = {}
    for p in P:
        kp = blocker_wall(C, p, G)
        walls[p] = kp
        K |= kp
    return K, walls


def audit_center(C):
    C = Integer(C)
    E = 2 * C
    G = active_doors(C)
    P = blockers(C)
    K, walls = total_blocker_wall(C, G, P)
    survivors = [g for g in G if g not in K]
    raw = sum(len(walls[p]) for p in P)
    unique = len(K)
    overlap_loss = raw - unique

    result = {
        "C": C,
        "E": E,
        "G_count": len(G),
        "P_count": len(P),
        "P": P,
        "K_count": unique,
        "RAW": raw,
        "OverlapLoss": overlap_loss,
        "SurvivorCount": len(survivors),
        "FirstSurvivor": None,
        "L": None,
        "R": None,
        "MirrorOK": False,
        "PrimeOK": False,
        "PASS": False,
    }

    if survivors:
        g = survivors[0]
        L = C - g
        R = C + g
        result["FirstSurvivor"] = g
        result["L"] = L
        result["R"] = R
        result["MirrorOK"] = (L + R == E)
        result["PrimeOK"] = bool(is_prime(L) and is_prime(R))
        result["PASS"] = result["MirrorOK"] and result["PrimeOK"]

    return result


def print_result(res):
    print("------------------------------------------------------------")
    print(f"C = {res['C']}")
    print(f"E = {res['E']}")
    print(f"|G(C)| = {res['G_count']}")
    print(f"|P(C)| = {res['P_count']}  P(C) = {list(res['P'])}")
    print(f"|K(C)| = {res['K_count']}")
    print(f"RAW(C) = {res['RAW']}")
    print(f"OverlapLoss = {res['OverlapLoss']}")
    print(f"SurvivorCount = {res['SurvivorCount']}")
    print(f"FirstSurvivor g = {res['FirstSurvivor']}")
    print(f"L = {res['L']}")
    print(f"R = {res['R']}")
    print(f"MirrorOK = {res['MirrorOK']}")
    print(f"PrimeOK = {res['PrimeOK']}")
    print(f"PASS = {res['PASS']}")


def main():
    test_centers = [30, 60, 90, 120, 300, 3000, 30000]
    all_pass = True
    print("NID / HELIX GOLD BACH SAGE AUDIT")
    print("No web. No probability. No random model. Exact finite engine objects.")
    for C in test_centers:
        res = audit_center(C)
        print_result(res)
        all_pass = all_pass and res["PASS"]

    print("------------------------------------------------------------")
    if all_pass:
        print("SAGE_AUDIT_PASS")
    else:
        print("SAGE_AUDIT_FAIL")


if __name__ == "__main__":
    main()
