# ============================================================
# UNIT II - DATA MANIPULATION & VISUALIZATION
# ============================================================


# ============================================================
# 1. DATA IMPORT AND EXPORT
# ============================================================

# DATA IMPORT
# Data import means bringing data from an external file into R.


# ------------------------------------------------------------
# Reading a CSV file
# ------------------------------------------------------------

# demo.csv is the file name
# data is the R object where the imported data is stored

data <- read.csv("demo.csv")

# View the data
data

# View first few rows
head(data)

# View last few rows
tail(data)

# Check structure of the data
str(data)

# Get summary of the data
summary(data)


# ------------------------------------------------------------
# Reading an Excel file
# ------------------------------------------------------------

# Install the package only once
install.packages("readxl")

# Load the package
library(readxl)
OR
require(readxl)

# demo.xlsx is the Excel file
data <- read_excel("demo.xlsx")
OR
data=read_excel("C:/Users/nihar/OneDrive/Desktop/R Programming/Demo.xlsx")
change to
data=read_excel("C:\Users\nihar\OneDrive\Desktop\R Programming\Demo.xlsx")
OR use r
data=read_excel(r"C:/Users/nihar/OneDrive/Desktop/R Programming/Demo.xlsx")



# View the data
data

# Read a specific sheet
data <- read_excel("demo.xlsx", sheet = 2)


# ------------------------------------------------------------
# Exporting data
# ------------------------------------------------------------

# Export the data as a CSV file

write.csv(data, "demo_output.csv", row.names = FALSE)

# row.names = FALSE prevents R from adding row numbers
# as an additional column



# ============================================================
# 2. WORKING WITH BUILT-IN DATASETS
# ============================================================

# R contains datasets that can be used for practice.

# View available datasets
data()

# Load the mtcars dataset
data(mtcars)

# View the dataset
mtcars

# View first few rows
head(mtcars)

# Check structure
str(mtcars)

# Get summary
summary(mtcars)



# ============================================================
# 3. SUBSETTING DATA
# ============================================================

# Subsetting means selecting specific parts of a dataset.


# ------------------------------------------------------------
# Select one column
# ------------------------------------------------------------

data$Sales


# ------------------------------------------------------------
# Select multiple columns
# ------------------------------------------------------------

data[, c("Product", "Sales")]


# ------------------------------------------------------------
# Select specific rows
# ------------------------------------------------------------

# Select rows 1 to 5 and all columns

data[1:5, ]


# ------------------------------------------------------------
# Select specific rows and columns
# ------------------------------------------------------------

data[1:5, c("Product", "Sales")]


# Remember:
#
# data[rows, columns]
#
# data[1:5, ]
# = rows 1 to 5, all columns
#
# data[, c("Product", "Sales")]
# = all rows, only Product and Sales



# ============================================================
# 4. FILTERING DATA
# ============================================================

# Filtering means selecting rows based on a condition.


# Sales greater than 50000

data[data$Sales > 50000, ]


# Profit greater than 5000

data[data$Profit > 5000, ]


# ------------------------------------------------------------
# Multiple conditions
# ------------------------------------------------------------

# AND (&)
# Both conditions must be TRUE

data[data$Sales > 50000 & data$Profit > 5000, ]


# OR (|)
# At least one condition must be TRUE

data[data$Sales > 50000 | data$Profit > 5000, ]



# ============================================================
# 5. DATA MANIPULATION USING dplyr
# ============================================================

# dplyr is used for data manipulation and data wrangling.

# Install only once
install.packages("dplyr")

# Load package
library(dplyr)


# ------------------------------------------------------------
# filter()
# ------------------------------------------------------------

# filter() selects rows based on a condition

filter(data, Sales > 50000)


# Multiple conditions

filter(data, Sales > 50000 & Profit > 5000)


# ------------------------------------------------------------
# select()
# ------------------------------------------------------------

# select() selects columns

select(data, Product, Sales)


# Select multiple columns

select(data, Product, Region, Sales, Profit)


# ------------------------------------------------------------
# Combining filter() and select()
# ------------------------------------------------------------

data %>%
  filter(Sales > 50000) %>%
  select(Product, Region, Sales)


# %>% is the pipe operator.
#
# It passes the result of one step to the next step.



# ============================================================
# 6. HANDLING MISSING DATA
# ============================================================

# Missing values in R are represented by NA.


# Create a vector containing a missing value

marks <- c(80, 75, NA, 90, 65)

marks


# ------------------------------------------------------------
# Identify missing values
# ------------------------------------------------------------

is.na(marks)


# TRUE means the value is missing.
# FALSE means the value is not missing.


# ------------------------------------------------------------
# Count missing values
# ------------------------------------------------------------

sum(is.na(marks))


# ------------------------------------------------------------
# Remove missing values
# ------------------------------------------------------------

na.omit(marks)


# ------------------------------------------------------------
# Missing values in calculations
# ------------------------------------------------------------

mean(marks)

# Because marks contains NA, the result may be NA.


# Ignore missing values while calculating mean

mean(marks, na.rm = TRUE)

# na.rm = TRUE means ignore missing values.



# ============================================================
# 7. DATA VISUALIZATION USING ggplot2
# ============================================================

# ggplot2 is used to create visualizations.


# Install only once
install.packages("ggplot2")

# Load package
library(ggplot2)


# Basic structure:
#
# ggplot(data, aes(x = variable, y = variable)) +
#   geom_...


# ============================================================
# 8. BAR PLOT
# ============================================================

# Bar plot is useful for comparing values across categories.

ggplot(data, aes(x = Product, y = Sales)) +
  geom_col()


# ============================================================
# 9. SCATTER PLOT
# ============================================================

# Scatter plot is used to examine the relationship
# between two numerical variables.

ggplot(data, aes(x = Sales, y = Profit)) +
  geom_point()


# X-axis = Sales
# Y-axis = Profit
# Each point represents one observation.


# ============================================================
# 10. HISTOGRAM
# ============================================================

# Histogram shows the distribution of a numerical variable.

ggplot(data, aes(x = Sales)) +
  geom_histogram()


# ============================================================
# CHOOSING THE RIGHT VISUALIZATION
# ============================================================

# Compare values across categories
# -> Bar Plot
#
# Examine relationship between two numerical variables
# -> Scatter Plot
#
# Understand distribution of one numerical variable
# -> Histogram



# ============================================================
# 11. CUSTOMIZING PLOTS - LABELS
# ============================================================

ggplot(data, aes(x = Sales, y = Profit)) +
  geom_point() +
  labs(
    title = "Relationship Between Sales and Profit",
    x = "Sales",
    y = "Profit"
  )


# title = chart title
# x = X-axis label
# y = Y-axis label



# ============================================================
# 12. THEMES
# ============================================================

# Themes change the overall appearance of the graph.

ggplot(data, aes(x = Sales, y = Profit)) +
  geom_point() +
  theme_minimal()


ggplot(data, aes(x = Sales, y = Profit)) +
  geom_point() +
  theme_classic()



# ============================================================
# 13. COLORS
# ============================================================

# color changes the colour of points/lines

ggplot(data, aes(x = Sales, y = Profit)) +
  geom_point(color = "blue")


# fill changes the colour inside bars/areas

ggplot(data, aes(x = Product, y = Sales)) +
  geom_col(fill = "steelblue")



# ============================================================
# 14. PRACTICE DATASET
# ============================================================

data <- data.frame(
  Product = c("Laptop", "Phone", "Tablet", "Laptop",
              "Phone", "Tablet", "Laptop", "Phone"),
  Region = c("North", "South", "North", "South",
             "North", "South", "North", "South"),
  Sales = c(65000, 45000, 30000, 72000,
            52000, 28000, 80000, 60000),
  Profit = c(8000, 6000, 4000, 9500,
             7000, 3500, 11000, 7500)
)

data



# ============================================================
# PRACTICE QUESTIONS
# ============================================================

# Q1. Display only the Product column.


# Q2. Display only Product and Sales.


# Q3. Display the first five rows.


# Q4. Display observations where Sales are greater than 50000.


# Q5. Display observations where Profit is greater than 7000.


# Q6. Display observations where Sales are greater than
#     50000 AND Profit is greater than 7000.


# Q7. Using filter(), display products where Sales
#     are greater than 50000.


# Q8. Using select(), display Product, Region and Sales.


# Q9. Use filter() and select() together to display
#     Product and Sales where Sales are greater than 50000.


# Q10. Create a vector:
#      marks <- c(80, 75, NA, 90, 65)
#      Identify the missing value.


# Q11. Count the number of missing values.


# Q12. Calculate the mean while ignoring the missing value.


# Q13. Create a bar plot comparing Sales across Products.


# Q14. Create a scatter plot showing the relationship
#      between Sales and Profit.


# Q15. Create a histogram showing the distribution of Sales.


# Q16. Add an appropriate title and axis labels
#      to your scatter plot.


# Q17. Apply a theme to your visualization.


# Q18. Change the colour of the points in your scatter plot.



# ============================================================
# UNIT II - QUICK REVISION
# ============================================================

# DATA IMPORT
# read.csv()
# read_excel()
# write.csv()


# INSPECTING DATA
# head()
# tail()
# str()
# summary()


# SUBSETTING
# data$Sales
# data[1:5, ]
# data[1:5, c("Product", "Sales")]


# FILTERING
# data[data$Sales > 50000, ]


# dplyr
# filter()
# select()


# MISSING DATA
# is.na()
# sum(is.na())
# na.omit()
# na.rm = TRUE


# ggplot2
# ggplot()
# aes()
# geom_col()
# geom_point()
# geom_histogram()
# labs()
# theme_minimal()
# theme_classic()


# VISUALIZATION SELECTION
#
# Bar Plot      -> Compare categories
# Scatter Plot  -> Relationship between two numerical variables
# Histogram     -> Distribution of one numerical variable