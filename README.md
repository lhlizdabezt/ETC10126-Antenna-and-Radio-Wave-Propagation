<p align="center">
  <img src="assets/github/course-hero.svg" alt="Schematic of a four-element broadside antenna array" width="100%" />
</p>

<h1 align="center">ETC10126 Antenna and Radio-Wave Propagation</h1>

<p align="center">
  <a href="https://github.com/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation/releases/latest"><img src="https://img.shields.io/github/v/release/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation?style=flat-square" alt="Latest release" /></a>
  <img src="https://img.shields.io/badge/Class-23DTV__CLC1-161616?style=flat-square" alt="Class 23DTV CLC1" />
  <img src="https://img.shields.io/badge/Author-Luong%20Hai%20Long-161616?style=flat-square" alt="Author Luong Hai Long" />
  <img src="https://img.shields.io/badge/Typst-Source-0F62FE?style=flat-square" alt="Typst source" />
  <img src="https://img.shields.io/badge/MATLAB-Studies-0F62FE?style=flat-square" alt="MATLAB studies" />
</p>

This repository presents worked examples for antenna theory and radio-wave propagation. It includes Typst derivations, MATLAB radiation-pattern models, and review notes on array geometry, far-field assumptions, and link-budget calculations.

<p align="center">
  <img src="assets/github/course-evidence-motion.gif" alt="Normalized array-factor amplitude for a four-element broadside array at 0, 60, and 90 degrees" width="900" />
</p>

The bars sample the normalized array-factor amplitude every 3° from the positive array axis. Four equally weighted elements are spaced 0.3 wavelengths apart and driven in phase. The amplitude reaches 1 at broadside (90°). The [MATLAB study](BroadSide_EndFire_BaiHoc.m) uses this geometry. A [static plot](assets/github/course-evidence-preview.png) shows the same samples.

The [v1.0.0 release](https://github.com/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation/releases/tag/v1.0.0) contains the exam study pack. [v1.0.1](https://github.com/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation/releases/tag/v1.0.1) provides the updated MATLAB studies and broadside plot. The [v1.0.2 release](https://github.com/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation/releases/tag/v1.0.2) contains the English Chapter 2a report and six reproducible radiation-pattern plots.

## A 900 MHz link between half-wave dipoles

Does the 20 m label give the horizontal distance or the length of the radio path? With a 45° elevation angle, the horizontal reading gives a 28.28 m path and 7.92 µW at the load. A 20 m path gives 15.84 µW. The factor of two follows from inverse-square spreading.

![Modeled load power drops from 15.84 to 7.92 microwatts when the path increases from 20 to 28.28 meters.](friis/range.png)

1. Read the [one-page derivation](friis/link-budget.pdf) for the source voltage convention, mismatch factors, and half-wave dipole pattern.
2. Run `python friis/link_budget.py` with Python 3.9 or later. The [script](friis/link_budget.py) checks the dipole pattern and both power estimates using the standard library.
3. To regenerate the figure, install Matplotlib and add `--plot` to the command. Rebuild the [source](friis/link-budget.typ) with `typst compile friis/link-budget.typ` using Libertinus Serif and Linux Biolinum.

The [study archive](https://github.com/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation/releases/download/v1.0.3/Antenna-Study-Notes.zip) includes five Vietnamese study notes, their editable sources, and an English reading guide. The estimates assume a free-space path and aligned linear polarization.

## Course context

| Field | Value |
|---|---|
| Course | Antenna and Radio-Wave Propagation |
| Course code | ETC10126 |
| Class | 23DTV_CLC1 |
| Program | Electronics and Telecommunications Engineering |
| Institution | VNUHCM - University of Science |
| Author | Luong Hai Long |
| Artifact language | English link budget, Chapter 2a report and repository documentation, with selected Vietnamese coursework artifacts |

## Engineering evidence

| Area | What is demonstrated | Evidence |
|---|---|---|
| Electromagnetic foundations | Coordinate systems, radiation fields, Poynting vector, power density, and far-zone assumptions | Typst notes and rendered PDFs |
| Antenna parameters | Radiation intensity, beamwidth, directivity, gain, polarization, polarization loss factor, and Friis transmission | Worked derivations and review sheets |
| Linear-wire antennas | Source-to-field reasoning, vector potential, short dipoles, current distributions, and radiation resistance | Detailed chapter notes and mock-exam solutions |
| Antenna arrays | Array-factor geometry, broadside and endfire phase conventions, pattern multiplication, and sign checks | MATLAB scripts and verified two-page solution |
| Propagation | Large-scale propagation review, link calculations, angle conversion, and calculator workflows | Final-exam outline and compact handbooks |
| Reproducibility | Source and PDF pairs, explicit assumptions, validation notes, and release-backed artifacts | Typst, MATLAB, release assets, and this repository map |

## Featured artifacts

| Purpose | PDF | Editable source |
|---|---|---|
| [Chapter 2a fundamental antenna parameters](chapter-2a/README.md) | [Open PDF](chapter-2a/antenna-parameters.pdf) | [Open Typst](chapter-2a/antenna-parameters.typ) |
| Final-exam study outline | [Open PDF](KyThiCuoiKy_20260818/De_Cuong_Cuoi_Ky_Anten_Truyen_Song_20260818.pdf) | [Open Typst](KyThiCuoiKy_20260818/De_Cuong_Cuoi_Ky_Anten_Truyen_Song_20260818.typ) |
| Two-sided A4 rapid-review sheet | [Open PDF](KyThiCuoiKy_20260818/Phieu_A4_Hai_Mat_Cuoi_Ky_20260818.pdf) | [Open Typst](KyThiCuoiKy_20260818/Phieu_A4_Hai_Mat_Cuoi_Ky_20260818.typ) |
| Focused final-exam problem set | [Open PDF](KyThiCuoiKy_20260818/Bo_Bai_Tap_Trong_Tam_Cuoi_Ky_20260818.pdf) | [Open Typst](KyThiCuoiKy_20260818/Bo_Bai_Tap_Trong_Tam_Cuoi_Ky_20260818.typ) |
| Trigonometry, Casio, Friis, and Chapter 2b handbook | [Open PDF](KyThiCuoiKy_20260818/So_Tay_Doi_So_Luong_Giac_Casio_Friis_2b_20260818.pdf) | [Open Typst](KyThiCuoiKy_20260818/So_Tay_Doi_So_Luong_Giac_Casio_Friis_2b_20260818.typ) |
| Antenna-array step-by-step solution | [Open PDF](Loi_Giai_Tung_Buoc_De_Lan3_CLC1_Mang_Anten_20260730.pdf) | [Open Typst](Loi_Giai_Tung_Buoc_De_Lan3_CLC1_Mang_Anten_20260730.typ) |
| Linear-wire antenna note | [Open PDF](Note_Bai_3_Anten_Day_Tuyen_Tinh_20260717.pdf) | [Open Typst](Note_Bai_3_Anten_Day_Tuyen_Tinh_20260717.typ) |
| CLC1 mock examination and solution | [Exam PDF](De_Thi_Thu_CLC1_Bien_The_01_20260723.pdf) and [solution PDF](Loi_Giai_De_Thi_Thu_CLC1_Bien_The_01_20260723.pdf) | [Exam Typst](De_Thi_Thu_CLC1_Bien_The_01_20260723.typ) and [solution Typst](Loi_Giai_De_Thi_Thu_CLC1_Bien_The_01_20260723.typ) |

## Repository map

| Path or pattern | Role | Publication status |
|---|---|---|
| `chapter-2a/` | Sixteen derivations, six plots, and figure-generation source | English report and source included |
| `KyThiCuoiKy_20260818/` | Final-exam outline, problem packet, rapid-review sheet, and calculation handbook | Source and final PDFs included; render cache excluded |
| `assets/` | Diagrams required by published Typst sources | Included |
| `assets/github/` | English repository hero and motion asset | Included |
| `*.typ` | Selected lecturer-aligned study and exam sources | Included by explicit allowlist |
| `*.m` | MATLAB radiation-pattern and array-factor exercises | Included |
| `lectures/`, board-photo folders, and old exam scans | Lecturer or classroom evidence | Local only |
| `tmp/`, `preview*/`, `qa*/`, `audit*/`, `mineru*/`, and `work*/` | Generated render, OCR, and QA intermediates | Local only |
| `.agents/`, `.codex/`, and `template_ref/` | Local tooling and retained templates | Local only |

## Build and review

### Compile a Typst artifact

```powershell
typst compile "KyThiCuoiKy_20260818\De_Cuong_Cuoi_Ky_Anten_Truyen_Song_20260818.typ"
```

The final-exam files import `KyThiCuoiKy_20260818/style.typ`. Other published notes are self-contained or use the checked-in `assets/` diagrams and the Typst Universe `cetz` package.

### Run the MATLAB studies

Open a published `.m` file in MATLAB and run it from the repository root. The plots distinguish element amplitude, normalized array-factor amplitude, and their product. MATLAB R2025b ran all seven studies and generated 19 figures. All sampled surface coordinates were finite.

The two array studies use the magnitude of the average of the element phasors. This evaluates to one when adjacent elements differ by an integer multiple of 2π radians. The implementation reproduces the closed-form sine ratio away from those points and avoids undefined samples at in-phase points. The finite-sum check used 1,000 off-zero offsets in [−π, π], five integer multiples of 2π, and the four-element null at π/2.

![Polar plot of the normalized four-element broadside pattern with equal lobes at 90 and 270 degrees in the x-z plane](assets/github/four-element-broadside-pattern.png)

Figure 1. Calculated amplitude for four elements spaced 0.3 wavelengths apart, with zero progressive phase. The x-z cut has unit element amplitude, so the combined pattern equals the array-factor amplitude. Regenerate the plot with:

```matlab
BroadSide_EndFire_BaiHoc
exportgraphics(figure(6), 'assets/github/four-element-broadside-pattern.png', ...
    'Resolution', 160, 'BackgroundColor', 'white', 'Padding', 18)
```

### Rebuild the array-factor plot

Use Python 3.10 or later with Pillow 10 or later. The [renderer](scripts/render_course_motion.py) sums the four element phasors, checks broadside amplitude and symmetry, and writes a PNG and a three-frame GIF.

```powershell
python -X utf8 scripts\render_course_motion.py
```

## Validation record

- The two-page antenna-array solution has searchable text on both A4 pages.
- Its geometry checks covered 200 randomized cases, its array-factor equivalence checks covered 1,150 randomized cases, and three phase-sign cases were verified.
- The original notes and the English link-budget derivation use different examples. Check the source voltage convention and range definition before comparing values.
- The plot shows amplitude. Square each value to obtain normalized power.

## Academic use and provenance

The repository contains study material authored by Luong Hai Long from course notes, assigned exercises, and lecturer conventions. Raw lecture slides, classroom photographs, historical exam scans, OCR output, and template references are intentionally excluded from the public history. The material is a study portfolio, not an official course publication and not a statement that notes are permitted in an examination room.

## FAQ

<details>
<summary><strong>Why are the study artifacts in Vietnamese?</strong></summary>

The course was taught in Vietnamese. The source documents retain the lecturer's notation and classroom terminology. Repository navigation, metadata, captions, labels, release notes, and new visual assets use US English.
</details>

<details>
<summary><strong>Which artifact should I read first?</strong></summary>

Start with the final-exam study outline, then use the two-sided A4 sheet for rapid review. Open the linear-wire and antenna-array sources when a complete derivation is required.
</details>

<details>
<summary><strong>How should the MATLAB plots be interpreted?</strong></summary>

Read the variable definition before comparing plots. A radial coordinate may be field amplitude, normalized array factor, or the product pattern. Squaring an amplitude pattern converts it to a power pattern only once.
</details>

<details>
<summary><strong>What calculator setting is most likely to cause an error?</strong></summary>

Angle mode. Check Degree or Radian before substitution, keep the mode consistent within a calculation, and verify one known-angle result before continuing.
</details>

<details>
<summary><strong>Can these sheets be brought into an examination?</strong></summary>

Only with explicit lecturer approval. A historical paper-note allowance does not establish the rules for a current examination.
</details>

## Contact

- GitHub: [lhlizdabezt](https://github.com/lhlizdabezt)
- LinkedIn: [linkedin.com/in/lhlizdabezt](https://www.linkedin.com/in/lhlizdabezt)
- Work email: [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com)
