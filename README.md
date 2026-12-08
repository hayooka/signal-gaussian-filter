# Signal transformation and Gaussian filtering

**EE/CE 301 Signals and Systems · Summer 2024 · American University of the Middle East (AUM), Kuwait**

## The problem

Analyse a signal in the time and frequency domains, and show how a filter changes it.

## The idea

Start from a triangular pulse built from ramps, transform it (shift, time-scale, amplitude-scale), take its Fourier transform, then pass it through a Gaussian low-pass filter by multiplying in the frequency domain and reconstructing with the inverse FFT.

## How it works

1. `x(t) = r(t+1) − 2r(t) + r(t−1)`, a triangular pulse
2. Time shift by 1.4 s, time scale by 8 and amplitude scale by 5.6 → `x_T(t)`
3. Gaussian filter `h(t)` with σ = 1
4. FFTs of `x`, `x_T` and `h`
5. `Y(ω) = X(ω)·H(ω)` and `y(t) = IFFT(Y)`, for both the original and the transformed signal
6. Plot `x(t)` against `y(t)` to show the smoothing

## Software and tools

MATLAB.

## How to run it

Run `src/signal_analysis.m` in MATLAB. It opens 13 figures, from `x(t)` through `y(t)`.

## Results

The Gaussian filter acts as a low-pass filter: the output is a smoothed version of the input, with the high-frequency content attenuated. All plots and the hand derivations are in the report.

## Figures

**x(t) → signal transformation → x_T(t) → Gaussian filter h(t) → y(t)**

![x(t) → signal transformation → x_T(t) → Gaussian filter h(t) → y(t)](images/block-diagram.jpg)

**MATLAB flowchart**

![MATLAB flowchart](images/flowchart.jpg)

**x(t)**

![x(t)](images/01-x.jpg)

**Time-shifted x(t)**

![Time-shifted x(t)](images/02-x-shift.jpg)

**Time-scaled**

![Time-scaled](images/03-x-scale.jpg)

**Amplitude-scaled: x_T(t)**

![Amplitude-scaled: x_T(t)](images/04-x-T.jpg)

**Gaussian filter h(t)**

![Gaussian filter h(t)](images/05-h.jpg)

**|X(ω)|**

![|X(ω)|](images/06-X-w.jpg)

**|X_T(ω)|**

![|X_T(ω)|](images/07-XT-w.jpg)

**|H(ω)|**

![|H(ω)|](images/08-H-w.jpg)

**|Y(ω)| = |X(ω)·H(ω)|**

![|Y(ω)| = |X(ω)·H(ω)|](images/09-Y-w.jpg)

**y(t)**

![y(t)](images/10-y.jpg)

**|Y_T(ω)|**

![|Y_T(ω)|](images/11-YT-w.jpg)

**y_T(t)**

![y_T(t)](images/12-yT.jpg)

**x(t) and the filtered y(t)**

![x(t) and the filtered y(t)](images/13-x-and-y.jpg)

## Team

- Farah Alhayek
- Ghadah Alajmi
- Reemas Alsubaiei

Instructor: Dr. Soydan Redif

Farah worked out the signal-transformation and Fourier-transform calculations.

## What's in this repo

| Path | What it is |
|---|---|
| `src/signal_analysis.m` | MATLAB script |
| `docs/report.docx` | Report with code and the 13 plots |
| `docs/slides.pptx` | Presentation: objectives, constraints, flowchart, calculations |
| `images/` | Photos, plots, diagrams and screenshots |

## License

Code is under the [MIT License](LICENSE). Reports, slides and figures in `docs/`, `circuits/` and `images/` are under [CC BY 4.0](docs/LICENSE).

Student ID numbers have been removed from the published reports, slides and figures.

---
Part of [Farah AlHayek's portfolio](https://hayooka.github.io/#coursework).
