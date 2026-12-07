from __future__ import annotations

import math
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np


ROOT = Path(__file__).resolve().parent
FIG_DIR = ROOT / "figures"
FIG_DIR.mkdir(exist_ok=True)

plt.rcParams.update(
    {
        "figure.dpi": 140,
        "savefig.dpi": 220,
        "font.size": 9,
        "axes.titlesize": 10,
        "axes.labelsize": 8,
    }
)


def spherical_xyz(theta: np.ndarray, phi: np.ndarray, r: np.ndarray) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    x = r * np.sin(theta) * np.cos(phi)
    y = r * np.sin(theta) * np.sin(phi)
    z = r * np.cos(theta)
    return x, y, z


def style_3d(ax, title: str) -> None:
    ax.set_title(title, pad=8)
    ax.set_xlabel("x (normalized)")
    ax.set_ylabel("y (normalized)")
    ax.set_zlabel("z (normalized)")
    ax.set_box_aspect((1, 1, 0.8))
    ax.view_init(elev=25, azim=-45)


def plot_surface(ax, theta_range: tuple[float, float], phi_range: tuple[float, float], func, title: str) -> None:
    theta = np.linspace(theta_range[0], theta_range[1], 160)
    phi = np.linspace(phi_range[0], phi_range[1], 180)
    phi_grid, theta_grid = np.meshgrid(phi, theta)
    r = np.maximum(func(theta_grid, phi_grid), 0)
    x, y, z = spherical_xyz(theta_grid, phi_grid, r)
    ax.plot_surface(x, y, z, cmap="viridis", linewidth=0, antialiased=True, alpha=0.96)
    style_3d(ax, title)


def upper_hemisphere_polar(theta_pos: np.ndarray, func_theta) -> tuple[np.ndarray, np.ndarray]:
    theta1 = theta_pos
    r1 = func_theta(theta1)
    theta2 = np.linspace(math.pi / 2, 3 * math.pi / 2, len(theta_pos) * 2)
    r2 = np.zeros_like(theta2)
    theta3 = np.linspace(3 * math.pi / 2, 2 * math.pi, len(theta_pos))
    r3 = func_theta(np.flip(theta1))
    return np.concatenate([theta1, theta2, theta3]), np.concatenate([r1, r2, r3])


def style_polar(ax, title: str) -> None:
    ax.set_theta_zero_location("N")
    ax.set_theta_direction(-1)
    ax.set_title(title, pad=12)
    ax.set_rticks([0.25, 0.5, 0.75, 1.0])
    ax.set_rlabel_position(135)


def save(fig, name: str) -> None:
    fig.tight_layout()
    fig.savefig(FIG_DIR / name, bbox_inches="tight")
    plt.close(fig)


def figure_ex5() -> None:
    func = lambda th, ph: np.cos(th) ** 2 * np.cos(3 * th) ** 2
    fig = plt.figure(figsize=(8.2, 3.8))
    ax1 = fig.add_subplot(1, 2, 1, projection="3d")
    plot_surface(ax1, (0, math.pi / 2), (0, 2 * math.pi), func, "Case 5: Upper-hemisphere pattern")

    ax2 = fig.add_subplot(1, 2, 2, projection="polar")
    theta, r = upper_hemisphere_polar(np.linspace(0, math.pi / 2, 500), lambda th: np.cos(th) ** 2 * np.cos(3 * th) ** 2)
    ax2.plot(theta, r, color="#b91c1c", lw=1.8)
    style_polar(ax2, "Polar cut through the axis")
    save(fig, "bai5_pattern.png")


def figure_ex8() -> None:
    fig = plt.figure(figsize=(8.2, 3.8))
    ax1 = fig.add_subplot(1, 2, 1, projection="3d")
    plot_surface(ax1, (0, math.pi / 2), (0, 2 * math.pi), lambda th, ph: np.cos(th), "Case 8: Upper-hemisphere cosine pattern")

    ax2 = fig.add_subplot(1, 2, 2, projection="polar")
    theta, r = upper_hemisphere_polar(np.linspace(0, math.pi / 2, 500), np.cos)
    ax2.plot(theta, r, color="#1d4ed8", lw=1.8)
    style_polar(ax2, "Normalized polar cut")
    save(fig, "bai8_pattern.png")


def figure_ex11() -> None:
    fig = plt.figure(figsize=(8.2, 7.0))
    for idx, m in enumerate((2, 3), start=1):
        func = lambda th, ph, mm=m: np.cos(th) ** mm
        ax3d = fig.add_subplot(2, 2, 2 * idx - 1, projection="3d")
        plot_surface(ax3d, (0, math.pi / 2), (0, 2 * math.pi), func, f"Case 11: U proportional to cos^{m}(theta)")
        axp = fig.add_subplot(2, 2, 2 * idx, projection="polar")
        theta, r = upper_hemisphere_polar(np.linspace(0, math.pi / 2, 500), lambda th, mm=m: np.cos(th) ** mm)
        axp.plot(theta, r, color="#047857", lw=1.8)
        style_polar(axp, f"Polar cut for m = {m}")
    save(fig, "bai11_patterns.png")


def figure_ex14() -> None:
    cases = [
        ("Pattern 1: sin(theta) sin(phi)", lambda th, ph: np.sin(th) * np.sin(ph), lambda th: np.sin(th), lambda ph: np.sin(ph)),
        ("Pattern 2: sin^2(theta) sin(phi)", lambda th, ph: np.sin(th) ** 2 * np.sin(ph), lambda th: np.sin(th) ** 2, lambda ph: np.sin(ph)),
        ("Pattern 3: sin^2(theta) sin^2(phi)", lambda th, ph: np.sin(th) ** 2 * np.sin(ph) ** 2, lambda th: np.sin(th) ** 2, lambda ph: np.sin(ph) ** 2),
    ]
    fig = plt.figure(figsize=(9.2, 9.3))
    theta_deg = np.linspace(0, 180, 600)
    phi_deg = np.linspace(0, 180, 600)
    for row, (title, func, elev, azim) in enumerate(cases):
        ax3d = fig.add_subplot(3, 3, row * 3 + 1, projection="3d")
        plot_surface(ax3d, (0, math.pi), (0, math.pi), func, title)

        ax_el = fig.add_subplot(3, 3, row * 3 + 2)
        ax_el.plot(theta_deg, elev(np.radians(theta_deg)), color="#7c2d12", lw=1.8)
        ax_el.axhline(0.5, color="0.45", ls="--", lw=0.9)
        ax_el.set_ylim(-0.05, 1.05)
        ax_el.set_xlim(0, 180)
        ax_el.set_title("Elevation cut (phi = 90 deg)")
        ax_el.set_xlabel("theta (deg)")
        ax_el.set_ylabel("U_n")
        ax_el.grid(True, alpha=0.3)

        ax_az = fig.add_subplot(3, 3, row * 3 + 3)
        ax_az.plot(phi_deg, azim(np.radians(phi_deg)), color="#1d4ed8", lw=1.8)
        ax_az.axhline(0.5, color="0.45", ls="--", lw=0.9)
        ax_az.set_ylim(-0.05, 1.05)
        ax_az.set_xlim(0, 180)
        ax_az.set_title("Azimuth cut (theta = 90 deg)")
        ax_az.set_xlabel("phi (deg)")
        ax_az.set_ylabel("U_n")
        ax_az.grid(True, alpha=0.3)
    save(fig, "bai14_patterns.png")


def figure_ex15() -> None:
    fig = plt.figure(figsize=(8.2, 3.8))
    ax1 = fig.add_subplot(1, 2, 1, projection="3d")
    plot_surface(ax1, (0, math.pi / 2), (0, 2 * math.pi), lambda th, ph: np.cos(th) ** 4 * np.sin(ph) ** 2, "Case 15: Upper-hemisphere pattern")
    ax2 = fig.add_subplot(1, 2, 2)
    theta_deg = np.linspace(0, 90, 500)
    ax2.plot(theta_deg, np.cos(np.radians(theta_deg)) ** 4, color="#b91c1c", lw=1.8)
    ax2.axhline(0.5, color="0.45", ls="--", lw=0.9)
    ax2.set_title("Elevation cut at phi = 90 deg")
    ax2.set_xlabel("theta (deg)")
    ax2.set_ylabel("U_n")
    ax2.set_xlim(0, 90)
    ax2.set_ylim(-0.05, 1.05)
    ax2.grid(True, alpha=0.3)
    save(fig, "bai15_pattern.png")


def u16(theta: np.ndarray, phi: np.ndarray | None = None) -> np.ndarray:
    theta = np.asarray(theta)
    out = np.zeros_like(theta, dtype=float)
    first = theta < math.pi / 6
    second = (theta >= math.pi / 6) & (theta < math.pi / 2)
    out[first] = 1.0
    out[second] = np.cos(theta[second]) / (math.sqrt(3) / 2)
    return out


def figure_ex16() -> None:
    fig = plt.figure(figsize=(8.2, 3.8))
    ax1 = fig.add_subplot(1, 2, 1, projection="3d")
    plot_surface(ax1, (0, math.pi), (0, 2 * math.pi), u16, "Case 16: Piecewise pattern")
    ax2 = fig.add_subplot(1, 2, 2, projection="polar")
    theta, r = upper_hemisphere_polar(np.linspace(0, math.pi / 2, 600), u16)
    ax2.plot(theta, r, color="#6d28d9", lw=1.8)
    style_polar(ax2, "Polar cut through the axis")
    save(fig, "bai16_pattern.png")


def main() -> None:
    figure_ex5()
    figure_ex8()
    figure_ex11()
    figure_ex14()
    figure_ex15()
    figure_ex16()
    print(f"Generated figures in {FIG_DIR}")


if __name__ == "__main__":
    main()
