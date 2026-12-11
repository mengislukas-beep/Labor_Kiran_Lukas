#import "../style.typ": *
#import "@preview/subpar:0.2.2"
#show: setup

#set document(title: "")
#set text(lang: "en", region: "GB")

// cSpell:locale en

#align(center)[
  #text(size: 15pt, weight: "bold")[
    Analyzing a mechanical Resonator using Moku:Go.
    
  ]

  #v(0.8em)

  #text(size: 11pt)[
    Lukas Mengis, Kiran Suda \
    08 December 2026
  ]
]

#v(2em)

#align(center)[
  #text(weight: "bold")[Abstract]
]

#v(0.5em)

#align(center)[
  #text[
    In this experiment we want to analyze determine the resonance frequency of a mechanical resonator. To analyze the data we are using the Moku:Go application. The main goal of this experiment is not the actual experiment but rather get an understanding and intuition about the setup and the Moku:Go app. In the end we were able to determine and plot the phase-shift and amplitude at different driving frequencies. The shape of the graphs reassembled what one would expect knowing the basics theory of waves resonance frequency. We measured the highest amplitude at around $approx 810$ Hz. This is roughly the resonance frequency at which the phase shift was $approx 0^°$. This is exactly what we expected. In the second part of the experiment we turned off the driving frequency at resonance frequency and used the experimental data to estimate the dampening factor. By making some assumption we got a dampening factor of $ Gamma approx 22.5$ $s^(-1)$. 
  ]
]

= Introduction
Resonance is something we experience everyday life, whether it's  by playing an instrument or playing with a yo-yo.  If we want to achieve the desired effect we often have to drive the system in the right frequency. Such a  simplified system (driven, damped harmonic oscillator) can be expressed by a differential equality:
$
  dot.double(x) + Gamma dot(x) +   k/m x = F_0 cos(omega)
$
This can be solved for this can be solved for the general solution of $X(omega)$ the amplitude and $phi(omega)$ the phase shift depending of $omega$
$
  => X(omega) =  (F_0 slash m)/sqrt((omega_0^2 -omega^2) + omega^2 Gamma^2) quadd  "and" quadd phi(omega) = tan^(-1) ((omega Gamma)/(omega_0^2 - omega^2))
$<eins>
with
$
  omega_0 = sqrt(k/m)
$<zwei>
These are the main equations we will use for this experiment. 
In the end we want to compare the theoretical graphs resulting from @eins and @zwei with the experimental values measured with the Moku:Go application.

= Experiment
The mechanical resonator of this experiment is a cantilever which is attached  only on one  side and can therefore freely oscillate. The vibrations of the cantilever can be driven by  a coil by changing the magnetic field with a certain frequency. A piezo element is connected to the cantilever which then amplifies the signal and can then be analyzed with Moku:Go. Moku:Go has input chanel 1 and 2 and output 1 and 2. In the Moku:Go application we are abe to change the driven frequency and then compare it with the frequency of coming from the piezo element. \

#figure(
  image("images/aufbau.png", width: 70%),
  caption: [
    The mechanical cantilever (i) mounted on a piezo element (ii) on a cylinder. This resulting signal get amplified by the amplifier (iii) and then read out with Moku:Go. The vibration can be driven magnetically with a coil (iv). @manual 
    
  ]
)
In the first part of the experiment we manually measured the $X,Y$ quadratures as well as their polar representation $R, Theta$. With this we could estimate the range in which the resonance frequency has to be. We then made frequency sweep of the estimated range. This was done by a Moku:Go frequency Response Analyzer @mokugo. This application produced us amplitude dataset and a phase shift dataset over the chosen range of the driven frequency. This allowed us to more precisely determine the resonance frequency. As a last step we did the ringdown experiment which means turning off the driven frequency and then measuring how the amplitude evolves in time. 





= Results
== Manual LIA Data
For this measurement we used the Lock-in Amplifier (LIA) to generate an output signal at different frequency and with $V_"pp" = 10 V$. We then measured the $X, Y$ quadratures, as well as their polar representation in terms of $R, Theta$. By observing the fluctuations in Voltage, we estimated $sigma_X = sigma_Y = sigma_R = sigma_Theta = 10 "mV"$. As settings for the LIA we used Gain is $0 "dB"$, Low-Pass-Filter is $100 "Hz"$ and $24 "dB/octave"$.



#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: right + horizon,
    inset: (x: 14pt, y: 4pt),
    stroke: none,
    fill: (_, row) => if row == 0 {
      rgb("#E8EDF3")
    } else if calc.odd(row) {
      rgb("#F5F7FA")
    },

    table.header(
      [*$f$ (Hz)*],
      [*$X$ (mV)*],
      [*$Y$ (mV)*],
      [*$R$ (mV)*],
      [*$Theta$ (mV)*],
    ),

    [750], [217],   [158],   [269],  [100],
    [770], [334],   [227],   [404],  [95],
    [780], [452],   [293],   [538],  [91],
    [790], [695],   [415],   [810],  [86],
    [795], [950],   [525],   [1086], [80],
    [800], [1475],  [689],   [1631], [69],
    [805], [2005],  [325],   [2047], [24],
    [810], [−181],  [−2096], [2105], [−265],
    [815], [−1158], [−1499], [1895], [−355],
    [820], [−933],  [−936],  [1324], [−375],
    [830], [−556],  [−460],  [723],  [−390],
    [850], [−305],  [−221],  [383],  [−402],
    [870], [−218],  [−143],  [261],  [−407],
    [900], [−149],  [−90],   [175],  [−414],
  ),
  caption: [
    Manual lock-in amplifier measurements. The uncertainty of each
    voltage reading is $plus.minus 10$ mV.
  ],
)<dataaaa>

== Data from Frequency Sweep <res_freq_sweep>
We used the Moku:Go Frequency Response Analyzer @mokugo to perform an automatic frequency sweep. We did two sweeps. For the first sweep we used a range from $770 "Hz"$ to $840 "Hz"$ with 2048 datapoints. We insured that $T_"filter" >> 1 / f$. Where $T_"filter"$ is the time the sweep rests on one frequency to measure its response and $f$ is the frequency. We used $20 "ms" = T_"filter" >> 1 / f_min = 1.3 "ms" >= 1 / f$. And a settling time of $0.5 "ms"$. The measured quantities are amplitude in dBm and the phase in degrees.

#subpar.grid(
  figure(
    image(
      "images/sweep1_amp.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Measurments of the amplitude.
    ],
  ),

  figure(
    image(
      "images/sweep1_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Measurments of the phase.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    First frequency sweep data.
  ],
)

For the second sweep we looked at frequencies from $800 "Hz"$ to $820 "Hz"$ with 2048 datapoints. We used again $T_"filter" = 20 "ms"$ and a settling time of $0.5 "ms"$.

#subpar.grid(
  figure(
    image(
      "images/sweep2_amp.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Measurments of the amplitude.
    ],
  ),

  figure(
    image(
      "images/sweep2_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Measurments of the phase.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Second frequency sweep data.
  ],
)

== Ringdown Data

For the ringdown, we used the LIA. We generated a signal of $810 "Hz"$ and connected it to the coil. The we turned the output off. We did this within the LIA software. By clicking the Out 2 button. This turns of the signal from the auxiliary output of the LIA. We then measured, how the Amplitude dropped off. We used the LIA polar representation to measure R. We used an amplitude of $10V_"pp"$ and a Low-Pass-Filter at $100 "Hz"$ and $24 "dB/octave"$. The Gain is at $0$. We again did two measurements. The first measurement has given:
#figure(
  image("images/ringdown1.png", width: 70%),

  caption: [
    First ringdown data. We only displayed the relevant time window. R is the polar representation in the LIA.
  ],
)

The second measurement has given:
#figure(
  image("images/ringdown2.png", width: 70%),

  caption: [
    Second ringdown data. We only displayed the relevant time window. R is the polar representation in the LIA.
  ],
)

= Data Analysis
== Manual LIA Data
To determine the resonance frequency $omega_0$ and the dampening constant $Gamma$, we fitted curves in the data. We did this for the $R$ and the $Theta$ data. From the manual @manual we have for $R$:
$
  R(omega) = (F_0 "/" m) / sqrt((omega_0^2 - omega^2)^2 + omega^2 Gamma^2)
$ <R_fit>
We used $F_0 "/" m$, $omega_0$, and $Gamma$ as fit parameters and used SciPy curve_fit @SciPy_curve_fit to optimize the parameters. This gave the following values:
$
  omega_0 &= (808.96 pm 0.05) "Hz"
  \
  Gamma &= (99.9 pm 0.7) "s"^(-1)
  \
  F_0 "/" m &= (1138000 pm 6000) "m/s"^2
$
For the errors we used curve_fit covariance matrix @SciPy_curve_fit. Since we inputted our errors from @dataaaa we used absolute_sigma = True. We did the same for the errors in the $Theta$ fit. For $Theta$ we have from the manual @manual:
$
  Theta(omega) = tan^(-1)((omega Gamma) / (omega_0^2 - omega^2))
$
Since the data for the phase is in Volts and not normed, we used a fit function with additional parameters $a$ and $b$. As well as the fit parameters $omega_0$ and $Gamma$. The additional parameters $a$ and $b$ importantly do not change the values of $omega_0$ and $Gamma$.
$
  Theta(omega) = a tan^(-1)((omega Gamma) / (omega_0^2 - omega^2)) + b
$ <Theta_fit>
Again using SciPy curve_fit @SciPy_curve_fit we got:
$
  omega_0 &= (808 pm 1) "Hz"
  \
  Gamma &= (24 pm 3) "s"^(-1)
  \
  a &= (-0.163 pm 0.003) "V/rad"
  \
  b &= (-0.152 pm 0.003) "V"
$

These values yield the following plots:
#subpar.grid(
  label: <manual_fit>,
  figure(
    image(
      "images/manual_res_curve.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Datapoints of the measurement of R (see in @dataaaa) as well as the fitted function of form @R_fit. R is the polar representation in the LIA.
    ],
  ),

  figure(
    image(
      "images/manual_res_curve_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Datapoints of $Theta$ (see in @dataaaa). And their fit curve of form @Theta_fit.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Fit curves of the manual measurement.
  ],
)

== Data from Frequency Sweep
As a first step we transformed the data from $"dBm"$ to Volts $V$. To do this we used:
$
  V prop 10^("dBm"/20)
$
Where $"dBm"$ means the data in $"dBm"$ unit and $V$ the data in Volts. We only did $10^("dBm" / 20)$, since the proportional does not change the values of $omega_0$ and $Gamma$.

We again used a fit function for the amplitude and a fit function for the phase to determine $omega_0$ and $Gamma$. Before that we determined the standard deviation around each point. This is to weigh the uncertain datapoints less in the fit. For the amplitude we did a Fourier transform of the data, and only kept the 120 (out of 2048) frequencies, which are absolutely the lowest. We then did the inverse Fourier, to get a function that is around the local mean of the data. We then subtracted this function without the noise from the original data. This leaves just the noise. We then calculated the standard deviation around each point by going 50 points in each direction (so 100 points in total). This gives the local standard deviation around each point. We did not do this for points closer than 50 to the edges. We also did not consider the points near the edges of the data in the fit (we cut 100 points from each side). Since the data for the phase does not end in the same range as it started, the method with Fourier did not work well. We instead used a moving average over 20 data points around each point (not at the edges) to get the smooth signal. We again subtracted the moving average from the raw data, to obtain only the noise. The exact calculation can be found in @python. We also plotted the noise and the noise free function in @more_plots. The local standard deviation of the points are used to weigh their significance in the fit.

We then used curve_fit @SciPy_curve_fit to obtain parameters for @R_fit and @Theta_fit. For the data of the Amplitude and using @R_fit. We got for the first sweep:
$
  omega_0 &= (810.168 pm 0.002) "Hz"
  \
  Gamma &= (19.44 pm 0.02) "s"^(-1)
  \
  F_0 "/" m &= (65480 pm 50) "m/s"^2
$
The errors come from the curve_fit covariance matrix. Here we used absolute_sigma = False. This data has the phase shift in degrees. Thus we set $a$ in @Theta_fit to $a = (360 / (2 pi)) "deg/rad"$. With this fixed $a$ we got from @Theta_fit and using curve_fit @SciPy_curve_fit:
$
  omega_0 &= (810.109 pm 0.002) "Hz"
  \
  Gamma &= (19.12 pm 0.03) "s"^(-1)
  \
  b &= (-56.03 pm 0.04) "deg"
$
Here we again used curve_fit covariance matrix @SciPy_curve_fit to obtain the uncertainties. We used absolute_sigma = False, since we did not have a predetermined error. This way the error is calculated from the uncertainty in the data itself. The fits give the following plots:

#subpar.grid(
  figure(
    image(
      "images/sweep1_fit.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Datapoints of sweep 1 amplitude (blue). Fitted function of form @R_fit in orange.
    ],
  ),

  figure(
    image(
      "images/sweep1_fit_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Datapoints of sweep 1 phase (blue). Fitted function of form @Theta_fit in orange.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Fit curves of sweep 1.
  ],
)

We did the same analysis for the second sweep. We found:
$
  omega_0 &= (810.0765  pm 0.0004) "Hz"
  \
  Gamma &= (19.334 pm 0.006) "s"^(-1)
  \
  F_0 "/" m &= (65350 pm 10) "m/s"^2
$
And using @Theta_fit and the phase data (again with $a = (360 / (2 pi)) "deg/rad"$) of the second sweep, we got:
$
  omega_0 &= (810.0608 pm 0.0006) "Hz"
  \
  Gamma &= (19.049 pm 0.007) "s"^(-1)
  \
  b &= (-55.65 pm 0.01) "deg"
$
The plotted data looks the following:

#subpar.grid(
  figure(
    image(
      "images/sweep2_fit.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Datapoints of sweep 2 amplitude (blue). Fitted function of form @R_fit in orange.
    ],
  ),

  figure(
    image(
      "images/sweep2_fit_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Datapoints of sweep 2 phase (blue). Fitted function of form @Theta_fit in orange.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Fit curves of sweep 2.
  ],
)

== Ringdown Data
From the differential equation, one can obtain a fit function for the ringdown. Below we did not consider an oscillating factor, since we are only interested in the amplitude and not the current deflection of the oscillator. From the manual @manual we have:
$
  ddot(x) + k / m x + Gamma dot(x) = 0
$
With the "Ansatz" $x(t) = exp(lambda t)$ one gets:
$
  lambda^2 + k / m + Gamma lambda = 0
  \
  lambda_(1, 2) = (-Gamma pm sqrt(Gamma^2 - 4 k / m)) / 2
$
Then if we assume that the system is lightly dampened the root term becomes imaginary, which would produce a cosine or sinus factor. Thus we used:
$
  x(t) = x_0 e^(-Gamma / 2 t)
$
We also only used datapoints to fit the data, which are below 1.5 V. We did this such that the initial slow drop off is not considered (see @ringdown1_fit and @ringdown2_fit). The first ringdown has given the values:
$
  Gamma &= (22.5 pm 0.1) "s"^(-1)
  \
  x_0 &= (280 pm 50) 10^9 V
$
The errors come again from the curve_fit covariance matrix with absolute_sigma = Fasle. And these values give the following plot:

The second ringdown has given the values:
$
  Gamma &= (22.6 pm 0.1) "s"^(-1)
  \
  x_0 &= (30 pm 2) 10^6 V
$
And these values give the following plot:
#subpar.grid(
  figure(
    image(
      "images/ringdown1_fit.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      First ringdown data (blue). Datapoints considered for fit (green). Fit function (orange).
    ],
  ), <ringdown1_fit>,

  figure(
    image(
      "images/ringdown2_fit.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Second ringdown data (blue). Datapoints considered for fit (green). Fit function (orange).
    ],
  ), <ringdown2_fit>,

  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
)

== Overview

All the results of the obtained values for $omega_0$ and $Gamma$ are listened in @overview

#figure(
  table(
    columns: (auto, auto, auto),
    align: right + horizon,
    inset: (x: 14pt, y: 6pt),
    stroke: none,
    fill: (_, row) => if row == 0 {
      rgb("#E8EDF3")
    } else if calc.odd(row) {
      rgb("#F5F7FA")
    },

    table.header(
      [],
      [*$omega_0$ [Hz]*],
      [*$Gamma$ [$s^(-1)$]*],
    ),

    table.cell(align: left + horizon)[*manual amplitude*],
    [$808.96 pm 0.05$],
    [$99.9 pm 0.7$],

    table.cell(align: left + horizon)[*manual phase*],
    [$808 pm 1$],
    [$24 pm 3$],

    table.cell(align: left + horizon)[*sweep 1 amplitude*],
    [$810.168 pm 0.002$],
    [$19.44 pm 0.02$],

    table.cell(align: left + horizon)[*sweep 1 phase*],
    [$810.109 pm 0.002$],
    [$19.12 pm 0.03$],

    table.cell(align: left + horizon)[*sweep 2 amplitude*],
    [$810.0765 pm 0.0004$],
    [$19.334 pm 0.006$],

    table.cell(align: left + horizon)[*sweep 2 phase*],
    [$810.0608 pm 0.0006$],
    [$19.049 pm 0.007$],

    table.cell(align: left + horizon)[*ringdown 1*],
    [-],
    [$22.5 pm 0.1$],

    table.cell(align: left + horizon)[*ringdown 2*],
    [-],
    [$22.6 pm 0.1$],
  ),

  caption: [
    Summary of obtained values for $omega_0$ and $Gamma$. The left column is the method how to obtain the values. The middle column are the values of the resonance frequency $omega_0$. The right column are the values of the dampening factor $Gamma$.
  ],
) <overview>

= Discussion
Overall the different methods to obtain $omega_0$ and $Gamma$ have yielded different values. Most of the $omega_0$ are not in the standard deviation of the other $omega_0$. The same goes for $Gamma$. Especially the $Gamma$ from the manual amplitude (see @overview) is more than 4 times larger, than all the other values. Then the values for the manual phase and both ringdown data sets, have produced values for $Gamma$, which lie $10% - 30%$ above all the $Gamma$ values obtained from the frequency sweeps. This is outside the calculated uncertainties. This points to some systematic errors. Systematic errors in all experiments could be changes in measurements due to internal resistance, for example in the cables. Also heating up of the materials, oscillator and circuits can cause errors. However we think that these effects are very minor and other effects cause the main errors. The calculated standard deviations of the sweeps and ringdowns only depend on the data itself. Therefore they are very small and do not take any other error into account.
== Manual LIA Data <disc_manual>
A possible source of error is inaccurate measurement and human error. It is possible that we made a mistake whilst copying the data and writing it down. Namely we could wrongly read the number or make a typing mistake whilst noting it down. Another source is the amount of measurements. Especially around the resonance frequency, the peak is very poorly explored. This can be seen well in @manual_fit. In @manual_fit the plot for the phase suggests, that we missed data on the peak. Such datapoints, could have larger Volt values and this would make $Gamma$ less and closer to the other results. We did a curve_fit @SciPy_curve_fit with a fixed value for $Gamma$ at $Gamma = 19.3 "s"^(-1)$. This yielded the following plot:
#figure(
  image("images/manual_res_curve_fixed.png", width: 60%),

  caption: [
    Curve fit @SciPy_curve_fit of manual amplitude data. The fit function was @R_fit with a fixed $Gamma$ at $Gamma = 19.2 "s"^(-1)$. (resulting parameters: $F_0 "/" m = (486000 pm 1000) "m/s"^2$ and $omega_0 = 807.561 pm 0.009 "Hz"$)
  ],
)
This fit does not match the datapoints well and indicates, that the datapoints have been measured without sufficient accuracy. To improve on this in future experiments, we would measure more points close to $omega_0$ and with more care. For the phase we would additionally measure reference points far away from $omega_0$ in either direction. This way we would know which voltage difference would correspond to a difference in $pi$ in radians. This would allow a conversion from the phase in voltage to radians without having to use the additional fit parameters $a$ and $b$ in @Theta_fit. Additionally we think that a better understanding of the LIA components would help in future experiments. Although we knew the working principle of the LIA, we were not sure how to set certain settings. An example for this would be the value for the Low-Pass-Filter, or if there is any difference when using different driving Voltages (we used $10 V_"pp"$).

== Data from Frequency Sweep
Systematic errors in the frequency sweeps could also be that certain settings were not right. Although we justified setting the averaging time $T_"filter" = 20 "ms"$ in @res_freq_sweep we were not sure what to use for the settling time. Also we noticed, that if we touched the table during the sweep, we could see a spike in the recorded data. Thus another source of error could be shocks to the system. To avoid this in the future, we would pay more attention to not interact with the oscillator in any way during the data collection (except the software).

== Ringdown Data
In the ringdown data we noticed that both datasets have a small dip a bit under 0.5 volts. In ringdown 1 it is only 1 datapoint and in ringdown 2 it is 2 datapoints. We do not know why this is. Both ringdown experiments yield a higher result for $Gamma$ than the sweeps. It is possible that the current was not instantly cut off. This is also indicated by the ringdown curves. Namely that at the beginning in the drop off it is smooth and not instant. However this would make $Gamma$ go smaller and not bigger in the measurement. So this would create an opposite error, so this cannot be the explanation. Another source of error could be that we did not drive the oscillator at its exact resonance frequency. Close to resonance a small difference in frequency can already have a big effect on the measurement. In future experiments we would try to already do a bit of analysis before the ringdown, in order to determine a more accurate estimation of $omega_0$. Additionally it might be worth doing ringdown experiments with slightly different driving frequenciese. Again the settings of the LIA could also create some errors, as discussed in @disc_manual.

= Conclusion
In this experiment we tried to identify the resonance frequency of a give experimental setup. First by manually measuring multiple frequencies, we   got a good estimation of the resonance frequency, which was at about $(808 pm 1)$ Hz. In this we only had a limited amount of datapoints which leafs space for errors. In the second part we made a Frequency Sweep which measures a lot of datapoints and give therefore a more accurate description. We could more precisely determine the resonance frequency at $(810 pm 0.002)$ Hz. This value lies not in the margin of error of the previous result. We concluded that this could be due to human errors. At the same time we could measure the phase shift between the input and output signal attached to the Moku:Go. It has shown a shape that we expected. Roughly at the resonance frequency we had a phase-shift of $0^°$. \
Since our setup doesn't work without friction.  We must have some dampening factor. This is what we tried to determine in the last part of the experiment. We made the ringdown experiment. In the Moku:Go application we turned off the driving frequency and observed the Intensity. The shape didn't match the theoretical calculation in case of when the riving frequency  shuts down immediately. We concluded that it takes some time for $F_0 cos(omega t) -> 0$. We therefore didn't consider all the datapoints namely only after the steep of the graphs resembled that of an exponential function. In the end we calculated the dampening factor at around $22.5 s^(-1)$. 






#bibliography("sources.bib")

#pagebreak()

#set heading(numbering: "A")
#counter(heading).update(0)
#set heading(numbering: "A.1.i")

= Appendix
== python skript <python>


#include "chapters/python.typ"








== additional plots <more_plots>
=== sweep 1 amplitude local standart deviation
#subpar.grid(
  figure(
    image(
      "images/sweep1_noise.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Noise of sweep 1 amplitude. Orange curve is local standart deviation.
    ],
  ),

  figure(
    image(
      "images/sweep1_cleaned.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Sweep 1 amplitude. Original data with noise in blue. The cleaned signal in orange.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Plots to show the caluclation steps to determine the local standart deviation of points. This is sweep 1 of amplitude.
  ],
)

=== sweep 1 phase local standart deviation
#subpar.grid(
  figure(
    image(
      "images/sweep1_noise_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Noise of sweep 1 phase. Orange curve is local standart deviation.
    ],
  ),

  figure(
    image(
      "images/sweep1_cleaned_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Sweep 1 phase. Original data with noise in blue. The cleaned signal in orange.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Plots to show the caluclation steps to determine the local standart deviation of points. This is sweep 1 phase.
  ],
)

=== sweep 2 amplitude local standart deviation
#subpar.grid(
  figure(
    image(
      "images/sweep2_noise.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Noise of sweep 2 amplitude. Orange curve is local standart deviation.
    ],
  ),

  figure(
    image(
      "images/sweep2_cleaned.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Sweep 2 amplitude. Original data with noise in blue. The cleaned signal in orange.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Plots to show the caluclation steps to determine the local standart deviation of points. This is sweep 2 amplitude.
  ],
)

=== sweep 2 phase local standart deviation
#subpar.grid(
  figure(
    image(
      "images/sweep2_noise_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: [
      Noise of sweep 2 phase. Orange curve is local standart deviation.
    ],
  ),

  figure(
    image(
      "images/sweep2_cleaned_phase.png",
      width: 100%,
      height: 6cm,
      fit: "contain",
    ),
    caption: 
    [
      Sweep 2 phase. Original data with noise in blue. The cleaned signal in orange.
    ],
  ),
  columns: (1fr, 1fr),
  gutter: 15pt,
  align: top,
  caption: [
    Plots to show the caluclation steps to determine the local standart deviation of points. This is sweep 2 phase.
  ],
)

= Uncertainties
All the uncertainties were done by using the function SciPy_curve_fit @SciPy_curve_fit. In the first part when we manually measured the different frequencies we chose the argument ```python absolute_sigma=True```. In the other parts we could download a full data set and therefore had ```python absolute_sigma = False```.
