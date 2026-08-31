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

| **Feature**                       | **Vector**                                      | **Matrix**                                            | **List**                                                         |
  | --------------------------------- | ----------------------------------------------- | ----------------------------------------------------- | ---------------------------------------------------------------- |
  | **Structure**                     | One-dimensional                                 | Two-dimensional (rows and columns)                    | Collection of different objects                                  |
  | **Data Type**                     | All elements must be of the same data type      | All elements must be of the same data type            | Elements can have different data types                           |
  | **Stores**                        | A sequence of values                            | Values arranged in rows and columns                   | Different types of data (numbers, text, vectors, matrices, etc.) |
  | **Can Have Row & Column Labels?** | No                                              | Yes                                                   | No                                                               |
  | **Naming Function**               | `names()`                                       | `rownames()`, `colnames()`                            | `names()`                                                        |
  | **Accessing Elements**            | `vector[ ]`                                     | `matrix[row, column]`                                 | `list$element` or `list[[ ]]`                                    |
  | **Common Functions**              | `length()`, `sum()`, `mean()`, `max()`, `min()` | `nrow()`, `ncol()`, `dim()`, `rowSums()`, `colSums()` | `length()`, `names()`                                            |
  | **Business Example**              | Monthly Sales                                   | Sales by Product and Quarter                          | Employee Profile containing Name, Salary, Skills and Performance |
  
  
#dataframe is used for multiple rows and columns of various datatypes.
Employee=data.frame(ID=c(101,102,103),Name=c("Rahul","Asha","Riya"),Salary=c(45000,52000,48000),Department=c("HR","Finance","Marcom"))

#add new column.
Employee$Bonus<-c(5000,6000,5500) 

>

            