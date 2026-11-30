# choosing file

file_path <- file.choose()
basename(file_path)

#file_path <- file.choose()
#file_path

readLines(file_path, n = 3)

# Line 1 is Title, Column Headings start Line 2
vax <- read.csv(file_path, skip = 1, check.names = FALSE, colClasses = "character")

names(vax)
View(vax)

#Looking at WA data
wa <- subset(vax, Geography == "Washington" & `School Year` == "2025-26")
View(wa)

wa[, c("Vaccine/Exemption", "Dose", "Estimate (%)")]

mmr_wa <- subset(wa, `Vaccine/Exemption` %in% c("MMR", "MMR (PAC)"))
View(mmr_wa)

#Current coverage estimate for WA is 90.6%
mmr_coverage <- as.numeric(mmr_wa[mmr_wa[["Vaccine/Exemption"]] == "MMR", "Estimate (%)"])
mmr_coverage

#Coverage gap compared to 95% benchmark
coverage_gap <- 95 - mmr_coverage
coverage_gap 

#WA Coverage gap = 4.4% 

#Kindergarten Population Size
kindergarten_population <- as.numeric(mmr_wa[mmr_wa[["Vaccine/Exemption"]] == "MMR", "Population Size"])
kindergarten_population

# Additional documented MMR completions needed to reach the 95% benchmark
additional_completions <- kindergarten_population * (coverage_gap / 100)
additional_completions

#WA needs 3327.764 (round up to 3328) children to be additionally vaccinated and documented to reach 95%

#Looking at National Level Kindergarten Data, All States

unique(vax[["Geography Type"]]) 

us_mmr <- subset(vax, `Geography Type` == "States" & `School Year` == "2025-26" & `Vaccine/Exemption` == "MMR")

us_mmr[["Geography"]] 

# 52 States reported, "New York" "NY - City of New York" and "Texas" "TX - City of Houston"
# Validated that CDC’s 2023–24 methodology explicitly says City of New York and City of Houston were already included in state totals.

subset(vax, `School Year` == "2025-26" & `Vaccine/Exemption` == "MMR" & grepl("New York|Texas|Houston", Geography))

# ASSUMPTION: 2025-2026 state totals also include NYC and Houston, consistent with CDC’s documented 2023–24 methodology; 
# Separate city records were excluded from aggregation to avoid double counting

state_mmr <- subset(vax, `Geography Type` == "States" & `School Year` == "2025-26" & `Vaccine/Exemption` == "MMR" & !grepl("City of", Geography, fixed = TRUE))
state_mmr[["Geography"]]

nrow(state_mmr)

#50 States 
#Alphabetical Order
sort(state_mmr[["Geography"]])

# Montana State information MISSING, also missing from 2021-2024.
# Missing data is not treated as zero vaccination coverage. 

state_mmr$coverage <- as.numeric(state_mmr[["Estimate (%)"]])

sum(is.na(state_mmr$coverage))

# Which states are below 95% PAC

state_mmr$coverage <- as.numeric(state_mmr[["Estimate (%)"]]) 
state_mmr$gap_pp <- pmax(0, 95 - state_mmr$coverage) 
state_mmr[, c("Geography", "coverage", "gap_pp")]
state_mmr$coverage 

#Kansas State also has missing estimates, States now equal 48 excluding Montana and Kansas

state_mmr$population <- as.numeric(state_mmr[["Population Size"]])
state_mmr[is.na(state_mmr$population), c("Geography", "Population Size")]

#Montana is MISSING, Kansas has no enrolement value

# States that are at or above 95% Coverage require 0 additional documented MMR vaccinations
state_mmr$additional_completions <- state_mmr$population * (state_mmr$gap_pp / 100)
state_mmr[, c("Geography", "additional_completions")]

#Adding all States with additional available estimates needed
total_completions <- sum(state_mmr$additional_completions, na.rm = TRUE)
total_completions

# 111,512 additional documented MMR completions needed on a USA National Kindergarten enrollement level to reach 95% coverage

# Identifying largest State Gaps (largest to smallest)

state_mmr[order(-state_mmr$additional_completions), c("Geography", "additional_completions")]

# Top 3 Largest MMR documented vaccination Gaps: 1) Florida, 2) Ohio, 3) Georgia

ranked_mmr <- state_mmr[order(-state_mmr$additional_completions), ]
head(ranked_mmr[, c("Geography", "coverage", "gap_pp", "additional_completions")], 5)

# Chart 1 = Top 5 States with Largest MMR Coverage Gaps 
top5 <- head(ranked_mmr, 5) 
barplot(
  top5$additional_completions,
  names.arg = top5$Geography,
  col = "violet",
  main = "USA Largest MMR Completion Gaps by State, 2025–26",
  ylab = "Estimated Additional Documented Completions to Reach 95%",
  las = 1
)

top5_share <- sum(top5$additional_completions) / total_completions * 100
round(top5_share, 1) 

# Florida, Ohio, Georgia, Texas, and Minnesota together account for approximately 37% of the additional documented MMR completions estimated to bring each included jurisdiction (48 States) to 95% coverage. 
# Analysis excluded Kansas and Montana as data was unavailable.

# write.csv(ranked_mmr, file.choose(new = TRUE), row.names = FALSE)

total_completions
round(top5_share, 1) 
