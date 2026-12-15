"""Compute load power for the two range conventions in the CLC1 example."""

from argparse import ArgumentParser
from math import cos, hypot, isclose, log10, pi, sin, sqrt
from pathlib import Path

WAVELENGTH_M = 3.0e8 / 900e6
AVAILABLE_W = 120**2 / (8 * 50)
MISMATCH = 1 - ((73 - 50) / (73 + 50))**2
EFFICIENCY = 0.80
RANGES_M = (20, hypot(20, 20))


def directivity(theta):
    """Half-wave dipole directivity at a polar angle in radians."""
    if not 0 <= theta <= pi:
        raise ValueError("Polar angle outside [0, pi]")
    if theta in (0, pi):
        return 0.0
    return 1.643 * (cos(pi * cos(theta) / 2) / sin(theta))**2


def load_w(distance):
    """Far-field, aligned linear polarization and symmetric antennas."""
    if distance <= 0:
        raise ValueError("Range must be positive")
    pattern = directivity(pi / 4) * directivity(3 * pi / 4)
    spreading = (WAVELENGTH_M / (4 * pi * distance))**2
    return AVAILABLE_W * (EFFICIENCY * MISMATCH)**2 * pattern * spreading


def plot():
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    fig, ax = plt.subplots(figsize=(8, 3.3), layout="constrained")
    ranges = [16 + i / 10 for i in range(261)]
    ax.plot(ranges, [1e6 * load_w(r) for r in ranges], lw=2.6, color="#104460")
    for r in RANGES_M:
        p = 1e6 * load_w(r)
        ax.scatter([r], [p], color="#ad4823", s=52, zorder=3)
        ax.annotate(f"{r:.2f} m   {p:.2f} µW", (r, p), xytext=(9, 7),
                    textcoords="offset points", color="#822f11", weight="bold")
    ax.set(xlabel="Line-of-sight range (m)", ylabel="Load power (µW)", ylim=(0, 26))
    ax.set_axisbelow(True)
    ax.grid(axis="y", color="#d2dbe0")
    ax.spines[["right", "top"]].set_visible(False)
    fig.savefig(Path(__file__).with_name("range.png"), dpi=200)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--plot", action="store_true", help="Rebuild range.png with Matplotlib")
    args = parser.parse_args()
    assert isclose(directivity(pi / 4), directivity(3 * pi / 4))
    assert isclose(directivity(pi / 2), 1.643)
    assert directivity(0) == directivity(pi) == 0
    assert isclose(load_w(20) / load_w(hypot(20, 20)), 2)
    for r, reference in zip(RANGES_M, [15.840704, 7.920352]):
        p = load_w(r)
        assert isclose(1e6 * p, reference, abs_tol=1e-6)
        print(f"{r:.3f} m   {1e6 * p:.6f} uW   {10 * log10(p * 1000):.4f} dBm")
    if args.plot:
        plot()
