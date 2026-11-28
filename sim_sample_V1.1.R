# Define a function to generate simulated exam marks on a 0-100 scale
RnormToMarks <- function(n = 10020, m = 0, s = 1) {
  a <- rnorm(n, m, s) # Generate values from a normal distribution
  a <- sort(a)        # Sort generated values in ascending order
  a <- a[11:10010]    # Trim off extreme values (outliers)
  r <- range(a)       # Find min and max values of the remaining vector
  
  return(round((a - r[1]) * 100 / (r[2] - r[1])))
}

# Define a custom helper function to calculate summary statistics
CalculateSummary <- function(x = 1:10) {
  summary.df <- data.frame(
    N = length(x),
    Min = min(x),
    Max = max(x),
    Mean = mean(x),
    SD = sd(x)
  )
  
  summary.df[, 2:5] <- round(summary.df[, 2:5],1)
  return(summary.df)
}


# Set seed for reproducibility and create baseline population vector
set.seed(231)
population.a <- RnormToMarks()

# Define a function to simulate sample means
SimulateSampleMeans <- function(pop = c(1:10), rpt = 100, ss = 64) {
  sample.means <- c()
  
  for (i in 1:rpt) {
    x <- sample(pop, ss, replace = TRUE)
    mu <- mean(x)
    sample.means <- c(sample.means, mu)
  }
  
  return(sample.means)
}

# --- SIMULATION 1: Sample size 64, Repetitions 100 ---
set.seed(231)
results.64.100 <- SimulateSampleMeans(pop = population.a, rpt = 100, ss = 64)
summary.64.100 <- CalculateSummary(results.64.100)

# --- SIMULATION 2: Sample size 64, Repetitions 1000 ---
set.seed(231)
results.64.1000 <- SimulateSampleMeans(pop = population.a, rpt = 1000, ss = 64)
summary.64.1000 <- CalculateSummary(results.64.1000)

# --- SIMULATION 3: Sample size 256, Repetitions 100 ---
set.seed(231)
results.256.100 <- SimulateSampleMeans(pop = population.a, rpt = 100, ss = 256)
summary.256.100 <- CalculateSummary(results.256.100)

# --- SIMULATION 4: Sample size 256, Repetitions 1000 ---
set.seed(231)
results.256.1000 <- SimulateSampleMeans(pop = population.a, rpt = 1000, ss = 256)
summary.256.1000 <- CalculateSummary(results.256.1000)

# Combine summary outputs vertically (row-wise binding) into a single data frame
combined.summary <- rbind(summary.64.100, summary.64.1000)
combined.summary <- rbind(combined.summary, summary.256.100)
combined.summary <- rbind(combined.summary, summary.256.1000)

# Create a data frame for sample size metadata
sample.size.df <- data.frame(SSize = c(64, 64, 256, 256))

# Column-bind the sample size metadata to the summary results table
final.results <- cbind(sample.size.df, combined.summary)
