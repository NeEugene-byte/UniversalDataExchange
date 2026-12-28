"""Check native wizard counts and projection parity, and summarize the raw samples."""
import argparse
import json
import math
import statistics
from collections import defaultdict
from pathlib import Path


def read_profile(path):
    scenarios = defaultdict(list)
    checks = []
    for line in path.read_text(encoding="utf-8-sig").splitlines():
        if line.startswith("{"):
            row = json.loads(line)
            scenarios[row["scenario"]].append(row)
        elif line:
            checks.append(line)
    if not checks or checks[-1] != "END|PASS":
        raise ValueError(f"Incomplete run: {path}")
    if not scenarios:
        raise ValueError(f"No measurements: {path}")
    return scenarios, checks[:-1]


def metric(row, name):
    return row["metrics"].get(name, {}).get("count", 0)


def summarize(rows):
    cold = [row["totalMs"] for row in rows if row["repeat"] <= 0]
    warm_series = [row["totalMs"] for row in rows if row["repeat"] > 0]
    warm = sorted(warm_series)
    return {
        "repetitions": len(warm),
        "coldCacheMs": cold,
        "medianColdCacheMs": statistics.median(cold),
        "firstTenWarmMedianMs": statistics.median(warm_series[:10]) if len(warm) >= 20 else None,
        "lastTenWarmMedianMs": statistics.median(warm_series[-10:]) if len(warm) >= 20 else None,
        "medianWarmMs": statistics.median(warm),
        "minWarmMs": min(warm),
        "maxWarmMs": max(warm),
        "p95WarmMs": warm[math.ceil(0.95 * len(warm)) - 1] if len(warm) >= 20 else None,
        "rulesCharacters": rows[0]["rulesCharacters"],
        "signature": metric(rows[0], "signature"),
        "rulesRoundTrip": metric(rows[0], "rulesRoundTrip"),
        "targetFields": metric(rows[0], "targetFields"),
        "projectionHash": rows[0]["projectionHash"],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("baseline", type=Path)
    parser.add_argument("after", type=Path)
    args = parser.parse_args()
    baseline, _ = read_profile(args.baseline)
    after, checks = read_profile(args.after)
    if not baseline.keys() <= after.keys():
        raise ValueError("An entire baseline scenario is missing in the optimized run")
    for case, rows in after.items():
        for row in rows:
            if row["outcome"] != "ok" or metric(row, "signature") != 1 or metric(row, "targetFields") != 1 or metric(row, "rulesRoundTrip") != 0:
                raise ValueError(f"Unexpected optimized counters for {case}")
            if row["projectionHash"] != rows[0]["projectionHash"]:
                raise ValueError(f"Projection changed during repetitions for {case}")
        for row in baseline.get(case, []):
            if (row["projectionHash"], row["rulesCharacters"]) != (rows[0]["projectionHash"], rows[0]["rulesCharacters"]):
                raise ValueError(f"Projection or fixture differs between runs for {case}")
    print(json.dumps({
        "checks": checks,
        "scenarios": {case: {"baseline": summarize(baseline[case]) if case in baseline else None,
                             "after": summarize(rows)} for case, rows in after.items()},
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
