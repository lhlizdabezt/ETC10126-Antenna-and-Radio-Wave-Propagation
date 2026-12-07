# Fundamental Antenna Parameters

This English edition documents Luong Hai Long's Chapter 2a coursework for ETC10126. The sixteen cases cover solid angle, radiation intensity, radiated power, beamwidth, directivity, and realized gain. The authored May 2026 Vietnamese submission and instructor worksheet remain in the local course archive.

[Read the report](antenna-parameters.pdf) · [Typst source](antenna-parameters.typ) · [Plot generator](render-patterns.py)

![Three normalized radiation surfaces with corresponding elevation and azimuth cuts](figures/bai14_patterns.png)

The dashed line in each principal cut marks half-power intensity. Case 14 compares exact directivity with two beamwidth estimates. The surface radius represents normalized intensity.

## Rebuild

Install Typst and Python 3 with NumPy and Matplotlib, then run these commands from this directory.

```sh
python render-patterns.py
typst compile --pdf-standard a-2u antenna-parameters.typ antenna-parameters.pdf
```

The plots come from the analytical models in the report. The accompanying repository includes MATLAB studies for the same beamwidth and directivity concepts. [MATLAB studies](../README.md#run-the-matlab-studies)

## How the results were checked

Independent numerical quadrature checked the solid-angle integrals. Root solving checked half-power crossings. Directivity and realized gain were recalculated from the verified integrals and mismatch factors. For example, the cosine-product pattern has a 28.75° half-power beamwidth and a 60° first-null beamwidth. The upper-hemisphere cosine pattern has an exact peak directivity of 4, compared with the Kraus estimate of 2.8648.

**What is the difference between the two gains?** Radiation efficiency determines gain from directivity. Realized gain also accounts for the reflected fraction at the specified input reference impedance.

**Why do the beamwidth estimates differ from the exact result?** Beamwidths describe two cuts through the main lobe. The exact directivity uses the full angular power distribution, including broad tails and secondary lobes.
