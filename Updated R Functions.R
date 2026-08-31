100 #numeric
"India" #character
"TRUE" #chara
TRUE #logical
45.7 #numeric
50
64L 
#functions = sum (), mean (), max (
  min ()
  #packages: 
ggplot2, dplyr, readxl, tidyverse.
 #HOW TO INSTALL PACKAGE
install.packages("ggplot2")
require()

#MATRIX
sales = matrix(c(200,220,180,210), nrow = 2)

PRACTISE QUESTIONS
1. Create a vector called sales containing monthly sales (???)
25000, 30000, 28000, 35000, 40000 Find: Total Sales, Average Sales,
Maximum Sales
Minimum Sales
2. Create a vector containing:
Delhi
Mumbai
Bangalore
Chennai
Hyderabad then Display the vector.

3. Create a vector containing
101, 102, 103, 104, 105
Display only:
  Second value
Fourth value


numbers <- c(101, 102, 103, 104, 105)

numbers[2]

numbers[4]










#LIST
names, age, marks, status

students = list((Name ="rahul", Age = 20,marks = 14, Pass = TRUE))

FUNCTIONS
VECTOR
sales <- c(120, 135, 142, 160, 155)
names(sales) <- c("Jan","Feb","Mar","Apr","May")
| Function                     | Purpose            | Example                       |
  | ---------------------------- | ------------------ | ----------------------------- |
  | `length()`                   | Number of elements | `length(sales)`               |
  | `names()`                    | Display names      | `names(sales)`                |
  | `sum()`                      | Total              | `sum(sales)`                  |
  | `mean()`                     | Average            | `mean(sales)`                 |
  | `max()`                      | Highest value      | `max(sales)`                  |
  | `min()`                      | Lowest value       | `min(sales)`                  |
  | `sort()`                     | Arrange values     | `sort(sales)`                 |
  | `sort(..., decreasing=TRUE)` | Descending         | `sort(sales,decreasing=TRUE)` |
  
#Matrix Functions
  sales1 <- matrix(c(120,140,150,
                    180,200,220,
                    90,100,110),
                  nrow=3,
                  byrow=TRUE)

rownames(sales1) <- c("Laptop","Mobile","Tablet")
colnames(sales1) <- c("Q1","Q2","Q3")
| Function     | Purpose                   |
  | ------------ | ------------------------- |
  | `rownames()` | Show row names            |
  | `colnames()` | Show column names         |
  | `nrow()`     | Number of rows            |
  | `ncol()`     | Number of columns         |
  | `dim()`      | Rows and columns together |
  | `rowSums()`  | Total of every row        |
  | `colSums()`  | Total of every column     |
  | `rowMeans()` | Average of every row      |
  | `colMeans()` | Average of every column   |
  | `t()`        | Transpose matrix          |
  #INDEXING
  sales[2,]

sales[,3]
#List Functions

student <- list(
  Name="Rahul",
  Age=20,
  Marks=c(80,85,90),
  City="Bangalore"
)

| Function   | Purpose               |
  | ---------- | --------------------- |
  | `length()` | Number of elements    |
  | `names()`  | Display element names |
  | `$`        | Access by name        |
  | `[[ ]]`    | Access by position    |
  
  length(student)

names(student)

student$Name

student$Marks

student[[2]]

student[[3]]
#PROBLEM:
#"Suppose you want to store the details of 5 employees."
| Employee ID | Name  | Salary | Department |
  | ----------- | ----- | ------ | ---------- |
  | 101         | Rahul | 45000  | Finance    |
  | 102         | Asha  | 52000  | HR         |
  | 103         | Riya  | 48000  | Marketing  |
  Can we use a vector?
  Can we use a matrix?
  Can we use a list

#A Data Frame is a two-dimensional table where each column can have a different data type.
employee = data.frame(
  ID=c(101,102,103),
  Name=c("Rahul","Asha","Riya"),
  Salary=c(45000,52000,48000),
  Department=c("Finance","HR","Marketing")
)

Add New Column
employee$Bonus <- c(5000,6000,5500)

Modify Column
employee$Salary <- employee$Salary + 2000

Delete Column
employee$Bonus <- NULL
Filter

Salary above 48000
employee[employee$Salary>48000,] #use comma for specific column.

#if i want to alter a specifc record.
Metho1: Update using Row and Column Number
employee[1,3] <- 50000
1 ??? First row
3 ??? Third column (Salary)

Method 2: Update using Column Name
employee$Salary[1] <- 50000

# REVISIONS


"One employee" ??? Variable
"Five employee salaries" ??? Vector
"Sales across branches and quarters" ??? Matrix
"One employee with ID, Name, Salary, Department" ??? List
"Details of many employees" ??? Data Frame

############################################################
# BSBA361-5 R Programming
# Topic: Data Frames and Basic Operations (Base R)
# CHRIST (Deemed to be University)
############################################################

###############################
# CREATE A DATA FRAME
###############################

employee <- data.frame(
  ID = c(101,102,103),
  Name = c("Rahul","Asha","Riya"),
  Salary = c(45000,52000,48000),
  Department = c("Finance","HR","Marketing")
)

employee


###############################
# VIEW STRUCTURE OF DATA FRAME
###############################

str(employee)


###############################
# DISPLAY FIRST FEW ROWS
###############################

head(employee)


###############################
# DISPLAY COLUMN NAMES
###############################

names(employee)


###############################
# DISPLAY DIMENSIONS
###############################

dim(employee)


###############################
# NUMBER OF ROWS
###############################

nrow(employee)


###############################
# NUMBER OF COLUMNS
###############################

ncol(employee)


############################################################
# ACCESSING DATA
############################################################

# Display Salary column

employee$Salary


# Display Department column

employee$Department


# Display first employee

employee[1,]


# Display second employee

employee[2,]


# Display Name and Salary columns

employee[,c("Name","Salary")]


############################################################
# ADD A NEW COLUMN
############################################################

employee$Bonus <- c(5000,6000,5500)

employee


############################################################
# MODIFY AN ENTIRE COLUMN
############################################################

employee$Salary <- employee$Salary + 2000

employee


############################################################
# MODIFY A SPECIFIC RECORD
############################################################

# Change Rahul's Salary

employee$Salary[employee$Name=="Rahul"] <- 55000

employee


############################################################
# DELETE A COLUMN
############################################################

employee$Bonus <- NULL

employee


############################################################
# FILTER RECORDS
############################################################

# Employees with Salary greater than 48000

employee[employee$Salary > 48000,]


# Employees from Finance Department

employee[employee$Department=="Finance",]


############################################################
# SORTING (Base R)
############################################################

# Sort Salary in Ascending Order

employee[order(employee$Salary),]


# Sort Salary in Descending Order

employee[order(-employee$Salary),]


############################################################
# PRACTICE QUESTIONS
############################################################

# Q1 Create the following data frame.

student <- data.frame(
  RollNo = c(1,2,3),
  Name = c("Amit","Sneha","Priya"),
  Marks = c(75,88,92),
  City = c("Delhi","Mumbai","Bangalore")
)

student


# Q2 Add a new column called Grade.

student$Grade <- c("B","A","A")

student


# Q3 Increase Marks by 5.

student$Marks <- student$Marks + 5

student


# Q4 Change Amit's Marks to 90.

student$Marks[student$Name=="Amit"] <- 90

student


# Q5 Delete Grade column.

student$Grade <- NULL

student


# Q6 Display students scoring more than 85 marks.

student[student$Marks > 85,]


# Q7 Display students from Mumbai.

student[student$City=="Mumbai",]


# Q8 Sort students according to Marks.

student[order(student$Marks),]
