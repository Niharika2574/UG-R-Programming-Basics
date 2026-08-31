# 1. ROUND BRACKETS ( )
# ------------------------------------------------------------
# Mainly used with FUNCTIONS.
# Think: () = "DO something"

x <- c(10, 20, 30, 40)

mean(x)       # Calculate mean
length(x)     # Find number of elements
sum(x)        # Calculate total

# c() is also a function
x <- c(10, 20, 30, 40)


# 2. SQUARE BRACKETS [ ]
# ------------------------------------------------------------
# Mainly used to SELECT elements from an object.
# Think: [] = "SELECT something"

x[2]          # Select 2nd element
x[1:3]        # Select elements 1 to 3

# Example:
x <- c(10, 20, 30, 40)

x[2]
# Output: 20


# 3. WHY x[2, ] GIVES AN ERROR
# ------------------------------------------------------------
# A vector is ONE-DIMENSIONAL.
# It does not have rows and columns.

x <- c(10, 20, 30, 40)

x[2]          # CORRECT
# Selects 2nd element

x[2, ]        # ERROR
# There are no rows and columns in a vector.


# 4. COMMA INSIDE [ , ]
# ------------------------------------------------------------
# A comma is used when working with a
# TWO-DIMENSIONAL object such as a data frame or matrix.

# General pattern:
# object[row, column]

employee <- data.frame(
  Name = c("Rahul", "Asha", "Riya"),
  Salary = c(50000, 60000, 55000)
)

employee[2, ]
# Row 2, all columns

employee[, 2]
# All rows, column 2

employee[2, 2]
# Row 2, column 2


# EASY RULE:
# ------------------------------------------------------------
# No comma  -> select from a 1-dimensional object
# Comma      -> row and column selection in 2D objects
#
# x[2]          -> 2nd element
# employee[2, ] -> 2nd row, all columns
# employee[,2]  -> all rows, 2nd column


# 5. $ SIGN
# ------------------------------------------------------------
# $ is used to access an element/column by its NAME.

employee$Salary
# Gives the Salary column

employee$Name
# Gives the Name column

# Think:
# $ = "Give me this named part"


# 6. [] VS [[ ]] IN A LIST
# ------------------------------------------------------------
# Both are used to access list elements,
# but they behave differently.

emp <- list(
  Name = "Rahul",
  Salary = 60000,
  Department = "Finance"
)

emp[2]
# Gives the 2nd ELEMENT AS A LIST

emp[[2]]
# Gives the ACTUAL VALUE inside the 2nd element

emp$Salary
# Gives the actual value using the element name

# EASY RULE:
# []     -> keeps it as a list
# [[ ]]  -> extracts the actual value
# $      -> extracts by name


# 7. LOGICAL CONDITION
# ------------------------------------------------------------
# Comparisons such as >, <, ==, >=, <=, !=
# produce TRUE or FALSE.

x <- c(10, 20, 30, 40)

x > 20

# Result:
# FALSE FALSE TRUE TRUE

# R checks EACH value separately.


# 8. LOGICAL INDEXING
# ------------------------------------------------------------
# We can use the TRUE/FALSE result to FILTER values.

x[x > 20]

# Output:
# 30 40

# Think:
# CONDITION -> TRUE/FALSE -> FILTER


# 9. DATA FRAME FILTERING
# ------------------------------------------------------------

employee[employee$Salary > 50000, ]

# Read it as:
# "From employee, select the rows where
# Salary is greater than 50000,
# and keep all columns."

# The comma is important!
#
# employee[condition, ]
#                  ^
#                  all columns


# 10. = VS ==
# ------------------------------------------------------------
# =  is generally used for ASSIGNING a value
# == is used for COMPARING two values

x <- 10

x == 10

# x <- 10
# Means: PUT 10 INTO x

# x == 10
# Means: IS x EQUAL TO 10?


# 11. : OPERATOR
# ------------------------------------------------------------
# Creates a sequence of numbers.

1:5

# Output:
# 1 2 3 4 5

x <- c(10, 20, 30, 40, 50)

x[2:4]
# Selects elements 2, 3 and 4


# 12. POSITION VS VALUE
# ------------------------------------------------------------
# IMPORTANT:
# [ ] normally refers to POSITION/INDEX.

x <- c(100, 200, 300, 400)

x[2]
# Gives 200
# because 200 is in POSITION 2.

# It does NOT mean "find the value 2".


# ============================================================
# QUICK MEMORY RULES
# ============================================================

# ()   -> FUNCTION / DO SOMETHING
# []   -> SELECT
# [[ ]] -> EXTRACT ACTUAL VALUE FROM LIST
# $    -> SELECT BY NAME
# ,    -> ROW, COLUMN (2D objects)
# :    -> SEQUENCE
# > < == >= <= != -> COMPARISON
# <-   -> ASSIGN
# ==   -> COMPARE
# TRUE/FALSE -> LOGICAL RESULT