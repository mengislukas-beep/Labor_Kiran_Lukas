#import "../style.typ": *
#import "@preview/subpar:0.2.2"
#show: setup

#set document(title: "report absolute zero")

#align(center)[
  #text(size: 15pt, weight: "bold")[
    title
  ]

  #v(0.8em)

  #text(size: 11pt)[
    Lukas Mengis, Kiran Suda \
    11 December 2026
  ]
]

#v(2em)

#align(center)[
  #text(weight: "bold")[Abstract]
]

#v(0.5em)

#align(center)[
  #text[
    
  ]
]

= Introduction

= Experiment

= Results
== Manual LIA Data
For this measurment we used the Lock-in Amplifier (LIA) to generate an output signal at different frequencys and with $V_"pp" = 10 V$. We then measured the $X, Y$ quadratures, aswell as their polar representation in terms of $R, Theta$. By observing the fluctuations in Voltage, we estimated $sigma_X = sigma_Y = sigma_R = sigma_Theta = 10 "mV"$.

#figure(
  table(
    columns: 15,
    align: center + horizon,
    inset: (x: 9pt, y: 8pt),
    stroke: 0.4pt + gray.lighten(40%),

    table.cell(fill: rgb("#E8EDF3"))[
      *frequency [Hz]*
    ],
    [750],
    [770],
    [780],
    [790],
    [795],
    [800],
    [805],
    [810],
    [815],
    [820],
    [830],
    [850],
    [870],
    [900],

    table.cell(fill: rgb("#E8EDF3"))[
      *X [mV]*
    ],
    [$217 pm 10$],
    [$334 pm 10$],
    [$452 pm 10$],
    [$695 pm 10$],
    [$950 pm 10$],
    [$1475 pm 10$],
    [$2005 pm 10$],
    [$-181 pm 10$],
    [$-1158 pm 10$],
    [$-933 pm 10$],
    [$-556 pm 10$],
    [$-305 pm 10$],
    [$-218 pm 10$],
    [$-149 pm 10$],

    table.cell(fill: rgb("#E8EDF3"))[
      *Y [mV]*
    ],
    [$158 pm 10$],
    [$227 pm 10$],
    [$293 pm 10$],
    [$415 pm 10$],
    [$525 pm 10$],
    [$689 pm 10$],
    [$325 pm 10$],
    [$-2096 pm 10$],
    [$-1499 pm 10$],
    [$-936 pm 10$],
    [$-460 pm 10$],
    [$-221 pm 10$],
    [$-143 pm 10$],
    [$-90 pm 10$],

    table.cell(fill: rgb("#E8EDF3"))[
      *R [mV]*
    ],
    [$269 pm 10$],
    [$404 pm 10$],
    [$538 pm 10$],
    [$810 pm 10$],
    [$1086 pm 10$],
    [$1631 pm 10$],
    [$2047 pm 10$],
    [$2105 pm 10$],
    [$1895 pm 10$],
    [$1324 pm 10$],
    [$723 pm 10$],
    [$383 pm 10$],
    [$261 pm 10$],
    [$175 pm 10$],

    table.cell(fill: rgb("#E8EDF3"))[
      *$Theta$ [mV]*
    ],
    [$100 pm 10$],
    [$95 pm 10$],
    [$91 pm 10$],
    [$86 pm 10$],
    [$80 pm 10$],
    [$69 pm 10$],
    [$24 pm 10$],
    [$-265 pm 10$],
    [$-355 pm 10$],
    [$-375 pm 10$],
    [$-390 pm 10$],
    [$-402 pm 10$],
    [$-407 pm 10$],
    [$-414 pm 10$],
  ),

  caption: [
    Measured Data of the manual data from the LIA
  ],
)

== Data from Frequency Sweep
We used the Moku:Go Frequency Response Analyser @mokugo to perform an automatic frequency sweep. We did two sweeps. For the first sweep we used a range from $770 "Hz"$ to $840 "Hz"$ with 2048 datapoints. We insured that $T_"filter" >> 1 / f$. Where $T_"filter"$ is the time the sweep rests on one frequency to measure its response and $f$ is the frequency. We used $20 "ms" = T_"filter" >> 1 / f_min = 1.3 "ms" >= 1 / f$. And a settling time of $0.5 "ms"$. The measured quantities are amplitude in dBm and the phase in degrees.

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

For the second sweep we looked at frequencys from $800 "Hz"$ to $820 "Hz"$ with 2048 datapoints. We used again $T_"filter" = 20 "ms"$ and a settling time of $0.5 "ms"$.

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

For the ringdown, we used the LIA. We generated a signal of $810 "Hz"$ and connected it to the coil. The we turned the output off. We did this within the LIA software. We then measured, how the Amplitude dropped off. We again did two measurments. The first measurment has given:
#figure(
  image("images/ringdown1.png", width: 80%),

  caption: [
    First ringdown data. We only displayed the relevant time window. R is the polar representation in the LIA.
  ],
)

The second measurment has given:
#figure(
  image("images/ringdown2.png", width: 80%),

  caption: [
    Second ringdown data. We only displayed the relevant time window. R is the polar representation in the LIA.
  ],
)

= Data Analysis
== Manual LIA Data
To determine the resonance frequency $omega_0$ and the dampening constant $Gamma$, we fitted curves in the data. We did this for the $R$ and the $Theta$ data. We used:
$
  R(omega) = 
$

== Data from Frequency Sweep

== Ringdown Data

= Discussion

= Conclusion

#pagebreak()

#bibliography("sources.bib")

#pagebreak()

#set heading(numbering: "A")
#counter(heading).update(0)
#set heading(numbering: "A.1.i")

= Appendix
== python skript <python>
```python

```

= Error Propagation
