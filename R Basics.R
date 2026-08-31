100 #numeric
"India" #character because it's in quotes
"TRUE" #character
TRUE #logical
45.7 #float/numeric
64L #integer because L is added after the number. it converts numeric to integer
#vector: combining all data in a singular line and assign one variable name with the same datatype
marks=c(10,20,30,40) 
#c is used to combine/concatenate
salary=c(30000,35000,42000,28000,50000)
#operators are built-in functions like addition, subtraction, etc
functions=sum(),mean(),max(),min()
#packages: ggplat2, dplyr, readxl, tidyverse
#How to install a package
install.packages("ggplot2")
#CRAN is the data/package repository for R
#After installing, call the package using 3 methods, method 1 is:
library(ggplot2)
#method 2: go to pane 4, click on packages, check if ggplot2 is ticked, indicating it is installed
#method 3:
require(ggplot2)
#blue flag: in-built function, pink flag: variable assigned by you
#matrix: numeric data structured in rows and columns in form of A1, A2, B1, B2. A and B are columns. It is different from a dataframe as it accommodates single datatype.
#sales=matrix(c(200,220,180,210),nrow=2)


Practice questions
1. create a vector called sales containing monthly sales (25000,30000,28000,35000,40000). find:total sales, average sales, minimum sales, maximum sales.
solution: 
sales=c(25000,30000,28000,35000,40000)
sales
sum(sales)
mean(sales)
max(sales)
min(sales)

2. create a vector containing the following and display the vector:
  Delhi,Mumbai,Bangalore,Chennai,Hyderabad

#list: same as vector but you can add multiple datatypes unlike vector. 
names,age,marks,result
student=list(name="niharika",age=19,marks="14",Pass=TRUE)

#to see specific detail of a list, put dollar sign after variable name
#student$name

#create an employee with the ID 101, name=Riya, salary=45000, department=finance, permanent=TRUE.
employee=list(ID=101,Name="Riya",Department="Finance",Permanent=TRUE)
employee