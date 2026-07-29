# Pickle Play Analysis: Automated Detection of Baseball Rundown Events

## Overview

This project develops an R-based workflow for identifying and analyzing baseball pickle plays (rundown situations) from sequential game event data.

Developed as part of the SMT Data Challenge, this analysis focuses on transforming event-level baseball data into structured play-level sequences, detecting defensive rundown situations, and characterizing throwing patterns during pickle plays.

The project demonstrates how event-based sports data can be analyzed through data engineering, pattern detection, and statistical programming techniques.

---

## Research Question

How can sequential baseball event data be transformed into structured representations to automatically identify pickle plays and characterize defensive actions during rundown situations?

---

## Objectives

This project aims to:

- Transform event-level baseball data into play-level sequences
- Develop an automated pickle play detection algorithm
- Identify repeated defensive throw transitions associated with rundown situations
- Quantitatively characterize pickle play complexity

---

## Methods

### Event Sequence Reconstruction

Raw baseball events are collapsed by game and play to create sequential representations of each play.

Example:
1_2_3_2_3_2_3


represents a sequence containing repeated defensive transitions.

---

### Pickle Play Detection

Pickle plays are identified through repeated defensive throw transitions.

A defensive transition is represented as:
_2_3


Plays containing multiple consecutive transitions are classified as potential pickle plays.

---

### Sequence-Based Analysis

Detected pickle plays are summarized using:

- Number of identified pickle plays
- Number of defensive transitions
- Throw sequence length
- Game-level comparisons

---

## Results

The pipeline provides an automated framework for extracting pickle plays from sequential baseball event data.

The analysis enables:

- Detection of rundown situations
- Reconstruction of defensive throw sequences
- Quantitative comparison of pickle play characteristics

Detailed numerical results and visualizations are provided in the project report.

---

## Data Availability

The original SMT Data Challenge dataset and starter code are not included due to competition data restrictions.

The provided scripts demonstrate the analysis workflow and require access to the original dataset structure for full reproduction.

---

## Repository Structure


pickle-play-analysis/

├── R/
│ ├── 01_pickle_detection.R
│ └── README.md
│
├── data/
│ └── README.md
│
├── figures/
│
├── report/
│ └── pickle_play_analysis.Rmd
│
└── results/
└── README.md


---

## Technologies

- R
- tidyverse
- Data wrangling
- Event sequence analysis
- Statistical programming
- Sports analytics
- Data visualization

---

## Future Improvements

Future extensions include:

- Incorporating player tracking information
- Modeling probability of successful defensive outcomes
- Comparing team-level pickle play strategies
- Developing interactive visualizations

---

## Author

Jenna Lu