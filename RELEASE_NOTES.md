# v1.0.4 - Four-element broadside array

The three-frame plot highlights the calculated array-factor amplitude at 0°, 60°, and 90° for four equally weighted elements spaced 0.3 wavelengths apart with zero progressive phase. The renderer checks symmetry and unit broadside amplitude. The bars stay fixed while the sample highlight changes.

The plot archive includes the Python renderer, the MATLAB study and its phasor helper. The two separate study downloads retain the 900 MHz link-budget example and the original course notes.

# v1.0.3 - Compare two range assumptions for a 900 MHz dipole link

The new one-page derivation compares two readings of a 20 m dimension at 45° elevation. The longer path gives half the load power. The Python calculation checks both results, the broadside directivity, and the axial nulls.

- `Friis-Study.zip` contains the English PDF, Typst source, plot, and Python script. Extract it and run `python friis/link_budget.py`.
- `Antenna-Study-Notes.zip` contains five original Vietnamese study notes with the student number removed, their editable sources, a diagram, and an English guide.
- `SHA256SUMS-v1.0.3.txt` lists the checksums of the four downloads.

See the releases for [Chapter 2a](https://github.com/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation/releases/tag/v1.0.2) and [MATLAB studies](https://github.com/lhlizdabezt/ETC10126-Antenna-and-Radio-Wave-Propagation/releases/tag/v1.0.1).

# v1.0.0 - Public Course Portfolio

This release publishes a curated, evidence-backed portfolio for ETC10126 Antenna and Radio-Wave Propagation, class 23DTV_CLC1.

## Included

- Final-exam study outline, focused problem packet, two-sided A4 review sheet, and calculation handbook.
- Lecturer-aligned Typst sources and selected compiled PDFs for antenna parameters, linear-wire antennas, polarization, Friis transmission, and antenna arrays.
- MATLAB exercises for radiation patterns, directivity, beamwidth, broadside, endfire, and array-factor analysis.
- English repository navigation, course metadata, self-hosted SVG/GIF visuals, citation metadata, and reproducible build instructions.

## Validation

- Verified Typst compilation for the published source allowlist.
- Checked PDF page counts, text layers, replacement characters, and empty pages.
- Checked Markdown links against tracked files.
- Checked SVG text for ASCII safety and inspected the hero at GitHub width.
- Checked the motion asset dimensions, frames, file size, and representative frames.

## Publication boundary

Raw lecture slides, board photographs, old exam scans, OCR output, template references, and generated QA/render caches remain local and are not part of the public history.
