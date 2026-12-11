# usa-mmr-coverage-analysis
R Analysis of CDC's 2025-26 Reported US Kindergarten Vaccination Coverage to Assess MMR Coverage Gaps

# US Kindergarten MMR Coverage Gaps, 2025–26

Personal project using R and public CDC data to examine current 2025-2026 kindergarten MMR vaccination coverage, estimate additional documented completions needed to reach a 95% immunization benchmark and conclude an economic evaluation of break-even cases for re-instating a nation-wide MMR immunization requirement for kindergarten enrolment. 

## Motivation

The USA recently lost is Measles eradication status as of November 17 2026, reported by the Pan-American Health Organization (PAHO). This has thought to be due to several social factors including lack of trust in science beginning in 2020 (Perlis RH, Ognyanova K, Uslu A, et al., 2024). I have always been interested in the medical-anthropological study of vaccine hesitancy factors to develop better evidence-based approaches that systematically increase education and voluntary uptake of vaccines across diverse populations. I am extremely passionate about developing focused solutions for specific population gaps in reducing disease rates by breaking down barriers to vaccine market access and improving global healthcare equity. I hope my report can help evaluate how existing resources can be better distributed, their success measured and outcomes accurately reported on a sub-national population-specific scale. 


## Research Questions

1) Identifying State Coverage Gaps -  How many additional documented MMR completions would be needed for each USA state to reach at least 95% coverage?
2) Conditional Demand Estimates - How many dose-demand scenarios can we test to better understand completed vaccinations (MMR is 2-dose) and wastage assumptions?
3) Calculating Economic Break-Even Cases - Identifying the number of completed MMR vaccinations needed to offset the additional costs of restarting a MMR vaccination requirement for USA Kindergarten enrolment. 

## Current Findings

- Approximately 111,512 additional documented completions across 48 states and Washington, DC.
- Florida, Ohio, Georgia, Texas, and Minnesota account for approximately 37% of the estimated total.
- Kansas and Montana are excluded because the required data were unavailable.

## Method

For each reported Jurisdiction (State):

Additional Completions = Kindergarten Enrollment × Max(0, 95 − coverage percentage) / 100

States already at or above 95% contribute zero to the estimated coverage gap.

## Data Sources

CDC SchoolVaxView: Vaccination Coverage and Exemptions among Kindergartners.

https://data.cdc.gov/d/ijqb-a7ye

Analysis uses the CSV, Downloaded November 19, 2026.

## Files

- `01_mmr_analysis.R`: analysis script.
- `mmr_state_completion_gaps_2025_26.csv`: calculated results.
- `top5_mmr_completion_gaps.png`: chart of the five largest completion gaps.

## Limitations

These are approximate completion gaps based on reported coverage and enrollment, not vaccine dose requirements, predicted measles cases, or measures of individual susceptibility.

The 95% benchmark differs from CDC’s potentially achievable coverage (PAC) measure. 95% benchmark is used as a goal for reaching Measles herd immunity (Hijano DR, Orenstein WA, Oliveira CR, 2025). 

The analysis assumes that state totals include New York City and Houston, consistent with CDC’s documented 2023–24 methodology; separate city rows are excluded to avoid double counting.

## References (AMA)

Hijano DR, Orenstein WA, Oliveira CR. Measles Resurgence and the Fragility of Herd Immunity: Implications for Pediatric Infectious Disease Practice. J Pediatric Infect Dis Soc. 2025;14(11):piaf094. doi:10.1093/jpids/piaf094

Perlis RH, Ognyanova K, Uslu A, et al. Trust in Physicians and Hospitals During the COVID-19 Pandemic in a 50-State Survey of US Adults. JAMA Netw Open. 2024;7(7):e2424984. Published 2024 Jul 1. doi:10.1001/jamanetworkopen.2024.24984
