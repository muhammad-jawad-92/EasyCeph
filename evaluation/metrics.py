"""Per-landmark Euclidean distances in millimetres, using paired pixel coordinates."""
import json
import math
import statistics
import sys


def evaluate(rows, spacing=0.1):
    if len(rows) < 2 or not math.isfinite(spacing) or spacing <= 0:
        raise ValueError("Need two or more cases and positive pixel spacing")
    errors = [[] for _ in range(19)]
    for row in rows:
        actual, predicted = row["target"], row["prediction"]
        if len(actual) != 19 or len(predicted) != 19:
            raise ValueError("Each case must have 19 landmarks")
        for series, a, b in zip(errors, actual, predicted):
            if len(a) != 2 or len(b) != 2 or not all(map(math.isfinite, (*a, *b))):
                raise ValueError("Expected finite 2D points")
            series.append(math.dist(a, b) * spacing)
    return [{"landmark": i, "mre_mm": statistics.mean(x), "sd_mm": statistics.stdev(x)}
            for i, x in enumerate(errors, 1)]


if __name__ == "__main__":
    with open(sys.argv[1], encoding="utf8") as f:
        print(json.dumps(evaluate(json.load(f)), indent=2))
