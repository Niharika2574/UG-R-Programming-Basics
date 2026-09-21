# =========================================================
# UNIT 2 - DATA VISUALIZATION USING GGPLOT2
# =========================================================


# ---------------------------------------------------------
# 1. INSTALL AND LOAD GGPLOT2
# ---------------------------------------------------------

# Run only once
install.packages("ggplot2") or

install.packages("ggplot2", repos = "https://cloud.r-project.org", type = "binary")


# Load package
library(ggplot2)


# ---------------------------------------------------------
# 2. LOAD DATASET
# ---------------------------------------------------------

# Use built-in mtcars dataset
data(mtcars)

# View the data
head(mtcars)

# Check structure
str(mtcars)


# =========================================================
# 3. BASICS OF GGPLOT2
# =========================================================

# Basic structure

ggplot(mtcars, aes(x = mpg))


# ggplot() -> creates the graph
# mtcars   -> dataset
# aes()    -> tells R which variable to use
# x        -> X-axis
# y        -> Y-axis


# =========================================================
# 4. BAR PLOT
# =========================================================

# Bar plot is used to compare categories

ggplot(mtcars, aes(x = factor(cyl))) +
  geom_bar()


# factor(cyl) treats 4, 6 and 8 as categories


# ---------------------------------------------------------
# BAR PLOT WITH CUSTOMIZATION
# ---------------------------------------------------------

ggplot(mtcars, aes(x = factor(cyl))) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Number of Cars by Cylinders",
    x = "Number of Cylinders",
    y = "Number of Cars"
  ) +
  theme_minimal()


# =========================================================
# 5. SCATTER PLOT
# =========================================================

# Scatter plot is used to see the relationship
# between two numerical variables

ggplot(mtcars, aes(x = hp, y = mpg)) +
  geom_point()


# hp  -> X-axis
# mpg -> Y-axis
# geom_point() -> creates points


# ---------------------------------------------------------
# SCATTER PLOT WITH CUSTOMIZATION
# ---------------------------------------------------------

ggplot(mtcars, aes(x = hp, y = mpg)) +
  geom_point(color = "blue") +
  labs(
    title = "Horsepower vs Miles per Gallon",
    x = "Horsepower",
    y = "Miles per Gallon"
  ) +
  theme_minimal()


# =========================================================
# 6. HISTOGRAM
# =========================================================

# Histogram is used to understand the distribution
# of one numerical variable

ggplot(mtcars, aes(x = mpg)) +
  geom_histogram()


# ---------------------------------------------------------
# HISTOGRAM WITH CUSTOMIZATION
# ---------------------------------------------------------

ggplot(mtcars, aes(x = mpg)) +
  geom_histogram(fill = "skyblue") +
  labs(
    title = "Distribution of Miles per Gallon",
    x = "Miles per Gallon",
    y = "Number of Cars"
  ) +
  theme_minimal()


# =========================================================
# 7. WHEN TO USE WHICH GRAPH?
# =========================================================

# BAR PLOT
# Use when comparing categories
#
# Example:
# Number of cars according to cylinders


# SCATTER PLOT
# Use when studying the relationship
# between two numerical variables
#
# Example:
# Horsepower vs Miles per Gallon


# HISTOGRAM
# Use when studying the distribution
# of one numerical variable
#
# Example:
# Distribution of Miles per Gallon


# =========================================================
# 8. PRACTICE
# =========================================================

# Q1. Create a bar plot for gear

ggplot(mtcars, aes(x = factor(gear))) +
  geom_bar()


# Q2. Create a scatter plot for wt and mpg

ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point()


# Q3. Create a histogram for hp

ggplot(mtcars, aes(x = hp)) +
  geom_histogram()


# =========================================================
# 9. CHEAT SHEET
# =========================================================

# BASIC STRUCTURE

ggplot(data, aes(x = variable)) +
  geom_XXX()


# BAR PLOT
# Compare categories

ggplot(data, aes(x = variable)) +
  geom_bar()


# SCATTER PLOT
# Relationship between two numerical variables

ggplot(data, aes(x = variable1, y = variable2)) +
  geom_point()


# HISTOGRAM
# Distribution of one numerical variable

ggplot(data, aes(x = variable)) +
  geom_histogram()


# CUSTOMIZATION

labs()            # Add title and axis labels

theme_minimal()   # Change theme

color =           # Colour of points
  
  fill =            # Fill colour of bars