# Genetics in wildlife journals

Data and R code supporting the literature analysis in:

**“Should we put ‘genetics’ into the title of our paper in wildlife biology?”**

## Data

`works-csv-ReaVho6X6JmxEugsRrk5Pb.csv`

Records were retrieved from the OpenAlex web interface on 19 January 2026. The dataset contains publications from four wildlife journals from 1980–2025:

- Wildlife Biology
- European Journal of Wildlife Research
- Journal of Wildlife Management
- Wildlife Monographs

## Analysis

`01_literature_analysis.R`

The script searches publication titles and abstracts for predefined genetics-related terms, calculates the annual proportion of publications containing these terms, and reproduces Figure 1.
