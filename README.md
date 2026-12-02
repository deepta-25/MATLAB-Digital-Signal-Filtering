# Digital Signal Filtering and Noise Analysis

Compare a moving-average FIR filter and a first-order IIR low-pass filter on a synthetic noisy signal using base MATLAB.

## Run
Open signal_filtering.m in MATLAB and click Run. No additional toolbox is required.

## Signal model
Sampling rate: 1000 Hz. Desired sinusoid: 10 Hz. Interference: 180 Hz plus Gaussian noise. Random seed: 42.

## Filters
- FIR: 11-point moving average, group delay 5 samples.
- IIR: y[n] = (1-alpha)x[n] + alpha y[n-1], where alpha = exp(-2*pi*40/1000). The 40 Hz parameter sets the pole; the exact digital -3 dB frequency is slightly different.

## Analysis
The script plots time-domain signals, single-sided FFT magnitude and filter frequency responses. It prints SNR and RMSE against the known clean signal and checks that both filters reduce mean-square error. FIR metrics compensate group delay; IIR metrics retain causal phase distortion, so the comparison includes that difference.

SNR = 10 log10(sum(reference^2)/sum(error^2)).
RMSE = sqrt(mean(error^2)).

## Validation
Reproducible numerical experiment with assertions. Run the script to generate plots and numerical results.

## Simulation results

MATLAB execution results (2 December 2026):

| Signal | SNR (dB) | RMSE | SNR improvement (dB) |
|---|---:|---:|---:|
| Noisy | 3.15 | 0.4926 | — |
| FIR (delay aligned) | 19.33 | 0.0765 | 16.18 |
| IIR (causal) | 11.22 | 0.1946 | 8.07 |

The FIR and IIR filters reduced RMSE by approximately 84.47% and 60.50%, respectively. The time-domain comparison, single-sided spectrum and frequency response were generated successfully. Both filters attenuated high-frequency interference. FIR metrics compensate group delay while IIR metrics include causal phase distortion; the comparison is specific to this experiment.

## Simulation plots

### Time-domain comparison

![Time-domain comparison of clean, noisy, FIR and IIR signals](time_domain.png)

Both filters reduce rapid fluctuations while retaining the underlying sinusoid. The causal outputs exhibit delay.

### Single-sided FFT spectrum

![Single-sided FFT spectrum](frequency_spectrum.png)

The filtered spectra show attenuation of high-frequency interference, including the 180 Hz component. The screenshot is zoomed and does not show the 10 Hz peak.

### Filter frequency response

![FIR and IIR filter frequency response](filter_response.png)

The moving-average FIR exhibits periodic attenuation nulls, while the first-order IIR exhibits a smooth low-pass response. These plots are from the MATLAB simulation described above.
