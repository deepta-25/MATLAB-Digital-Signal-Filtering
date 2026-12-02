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
