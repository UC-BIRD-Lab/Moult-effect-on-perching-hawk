#-----------------------------------------------------------------------------------------------------------------
# This code reproduces the statistical analysis from the article
# "Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".
#
# Input:
# Download dataset from https://doi.org/10.6084/m9.figshare.30370573
# (modify the path to where you save this script).
#
# Output:
# F, p and R² values.
#-----------------------------------------------------------------------------------------------------------------

# ================================
# Load packages
# ================================
library(lmerTest)     # for lmer with KR tests
library(DHARMa)       # for residual normality check
library(performance)  # for R²
library(emmeans)      # for marginal means


# ================================
# Import dataset
# (Select .csv file from /stats/ folder)
# ================================
setwd("../data/data-computed/stats")

# data <- read.csv("wrist_span.csv", TRUE, ",")
# data <- read.csv("tail_incidence.csv", TRUE, ",")
# data <- read.csv("tail_span_FFT.csv", TRUE, ",")
# data <- read.csv("tail_incidence_FFT.csv", TRUE, ",")
data <- read.csv("forces.csv", TRUE, ",")


# ================================
# Convert categorical independent variable to factors
# ================================
factor_state <- as.factor(data$feathering_state)
factor_perch <- as.factor(data$perch_height)
factor_cycle <- as.factor(data$cycle)


# ================================
# Fit Linear Mixed-effects Model
# (Select header from .csv file - dependent variable)
# NOTE: add 'factor_cycle' if analyzing 'wrist_span.csv'
# ================================
outcome <- data$avg_lift

model_A <- lmer(
  outcome ~ factor_state + factor_perch + (1 | trial_id),
  data = data
)


# ================================
# Check residuals normality
# ================================
res <- simulateResiduals(model_A)
plot(res)
# testDispersion(res)


# ================================
# Compute ANOVA
# (KR is preferred for small sample size)
# ================================
anova_s <- anova(model_A, ddf = "Satterthwaite")
anova_kr <- anova(model_A, ddf = "Kenward-Roger")
print(anova_kr)


# ================================
# Compute R²
# ================================
r2_vals <- r2(model_A)
r2_marginal <- r2_vals$R2_marginal
r2_conditional <- r2_vals$R2_conditional
print(r2_marginal)
print(r2_conditional)


# ================================
# Get marginal means
# (to visualize if outcome increases/decreases with predictors)
# ================================
marg_state <- emmeans(model_A, ~ factor_state)
marg_perch <- emmeans(model_A, ~ factor_perch)
# marg_cycle <- emmeans(model_A, ~ factor_cycle)
print(marg_state)
print(marg_perch)


# ================================
# Get profile likelihood CIs for fixed effects
# ================================
ci <- confint(model_A, method = "profile")
print(ci)
