## Advanced Digital Signal Processing Projects

This repository contains the  design, implementation, and evaluation for three advanced DSP projects which have been combined in a single submission. They include: An audio sample rate conversion, an active noise cancellation (ANC) for headsets, and finally, performance analysis of 64-QAM OFDM systems.This project has been a collaborative effort of Nicholina Atswei Adjetey, Kwadwo Pobi Aning, Remy Marcel Nortey, and Frank Appiah, and the projects demonstrate efficient algorithms, hardware considerations, and performance evaluations using MATLAB and Python. They address real-world challenges in audio processing, noise control, and wireless communications.

 Project Overviews

1. Two-Stage Polyphase Sample Rate Converter (96 kHz to 44.1 kHz)
Implemented in MATLAB, this SRC bridges studio audio (96 kHz) and consumer formats (44.1 kHz) via a factorized ratio (147/320 = (3/4) × (49/80)). Uses Kaiser-window lowpass FIR filters (≤0.01 dB ripple, ≥100 dB attenuation). The two-stage design reduces filter taps and MAC operations by >90% compared to a single-stage approach (~45,000 taps). Includes simulations, complexity tables, and polyphase architecture for embedded efficiency.

2. DSP Core for Adaptive Active Noise Cancellation (ANC) Headset
A Python-based core using Filtered-X LMS (FxLMS) with variable step-size and VAD to suppress road-traffic noise (100 Hz–1 kHz) while preserving speech. Justified over RLS for MIPS/RAM constraints. Evaluated on CHiME-4-like synthetic data, achieving >3000 dB attenuation in <0.016 s and 0% distortion. Features system models, metrics (attenuation plots, spectrograms), and fixed-point hardware mapping.

3. Performance Analysis of Uncoded 64-QAM OFDM in Rayleigh Fading and AWGN Channels
Python simulation of 64-QAM OFDM with 100 Hz Doppler spread. Evaluates Schmidl-Cox synchronization, ZF/MMSE equalizers, and BER/ICI against AWGN bounds. Highlights challenges like residual CFO and estimation errors. Includes theoretical models, metrics (BER vs. Eb/N0, variance plots), and insights for mobile communications.

Technologies and Setup
- Languages/Tools: MATLAB (Project 1); Python with NumPy, SciPy, Matplotlib (Projects 2–3).
- Sampling Rates: 16 kHz where applicable; reproducible code with visualizations.
- Key Themes: Efficiency in multi-rate processing, adaptive algorithms under constraints, and robustness in fading channels.
