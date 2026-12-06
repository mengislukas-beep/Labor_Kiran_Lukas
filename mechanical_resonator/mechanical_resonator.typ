#import "../style.typ": *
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

= Data Analysis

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
