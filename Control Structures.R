"If I tell you that a student's marks are 65,
how will you decide whether the student passes?

If marks are greater than or equal to 40 ??? Pass.That sentence is the logic.
R programming simply converts this logic into code.
IF marks >= 40 ??? Pass
An if statement asks R a question.
R checks whether the answer is TRUE.
If TRUE, R executes the instructions inside the if.

if(marks >= 40){
    print("Pass")
}

(marks >= 40): Round brackets contain the condition/question that R has to check.
Curly brackets { } tell R which statements belong to the if condition.

if(condition)       ??? Ask the question

{                   ??? Start the instructions

   instruction 1
   instruction 2

}                   ??? End the instructions

if(marks >= 40){

    print("Pass")
    print("Congratulations")
    print("You passed the test")

}

marks <- 25
if does not mean "always do this". It means "do this ONLY if the condition is TRUE."

students <- data.frame(
  ID = 101:108,
  Name = c("Asha", "Rahul", "Riya", "Karan", "Meera", "Arjun", "Sneha", "Vikram"),
  Marks = c(85, 32, 67, 45, 28, 91, 56, 39),
  Attendance = c(92, 78, 88, 75, 65, 95, 82, 72)
)

students

marks <- 65

if(marks >= 40){
    print("Pass")
}


students$Marks >= 40

Practise now:

employee <- data.frame(
  ID = 201:208,
  Name = c("Ananya", "Rohan", "Priya", "Kunal", "Sneha", "Arjun", "Neha", "Vivek"),
  Salary = c(45000, 62000, 55000, 38000, 72000, 48000, 68000, 52000),
  Performance = c(78, 91, 65, 42, 88, 55, 95, 73),
  Attendance = c(94, 89, 76, 82, 97, 71, 92, 85)
)

employee

Ques 1 Take Rohan's salary.

Print:   "High Salary"

if his salary is greater than ???60,000.
employee$Salary[2]
if(employee$Salary[2]>=60000){
    print("High Salary")
}

Ques2.
Take Priya's performance.

Print:

"Good Performance"

if performance is 60 or above.

if(employee$Performance[3]>=60){
    print("Good Performance")
} else{
    print("Bad Performance")
}

Q3. Attendance Check

Take Kunal's attendance.

Print:
  
  "Good Attendance"

if attendance is 80 or above.

Ques4
Take Vivek's salary.

Print:

"High Salary"

if salary is greater than ???60,000.


ELSE
Suppose I don't want R to remain silent when the condition is FALSE. I also want R to tell me what to do when the condition is FALSE."

That's the purpose of else.

if(condition){

    instructions if TRUE

}else{

    instructions if FALSE

}


marks <- 35

if(marks >= 40){
    print("Pass")
}else{
    print("Fail")
}

if handles TRUE. else handles FALSE.

Ques.
Take Rohan's salary.

If salary is greater than ???60,000:

"High Salary"

Otherwise:

"Regular Salary"

salary <- employee$Salary[2]

if(salary > 60000){
    print("High Salary")
}else{
    print("Regular Salary")
}

Practise:

Ques 1
Take Priya's performance.

If performance is 60 or above:

"Good Performance"

otherwise:

"Needs Improvement"

Ques 2
Using Sneha's attendance:

Attendance ??? 75 ??? "Eligible"
Otherwise ??? "Attendance Shortage"
