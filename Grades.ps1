<# 
Ashton MacDonald
20184683 
#>
$gradenum = 0  
$gradeit = 0              # sets these variables to 0 because it would keep counting up when re-running script
$pass = 0      
$fail = 0                                                    
#Asks for the grades and puts them into a variable that only accepts integers. The nonewline is because you can't put a colour on a readhost and I want it to be coloured :)
Write-Host "How many grades would you like to enter: " -ForegroundColor Blue -NoNewLine
$gradenum = Read-Host 
$gradenum = $gradenum -as [int]                                                     # converts the grade number input to a integer
$grades = @()                                                                       # Creates an array for all the grades entered

if  ($gradenum -is [int]) {                                                         # checks if the input is an integer, if it is it proceeds with the doWhile loop
Write-Host  "Entered amount of grades to be checked is $gradenum. Proceeding..." -ForegroundColor Green

    do {                                                                            # While the amount of grades to be added >1, this will loop          
        $grade = Read-Host "What is the grade you would like to enter: " 
        $grade = $grade -as [int]
                 if ($grade -is [int] -and $grade -in 0..100) {                     # used a range because -ge and -le would only accept values of 1,10,100 before i knew that you have to specify [int] for each $
                    $grades += $grade                                                               # Appends the grade entered onto the grades array
                    $gradenum--                                                                     # if the number is between 0-100 it counts down the amount of grades so the doWhile loop ends
                    $gradeit++                 # counts up the amount of grades for output purposes
                    Write-Host "Grade ($gradeit) entered successfully."   -ForegroundColor Green    # Gives the user positive feedback and ensures code is working correctly :) 

                    if ($grade -in 0..49) {         # Counts failing grades
                     $fail++
                    } else {        # Counts passing grades
                     $pass++
                     }

                 } else {                            #if the user entered a number not between 0-100 it will display this message and ask again
                 Write-host "Invalid entry. Please enter a number value from 0 - 100." -ForegroundColor Red
                 }

    } while ( $gradenum -ge 1 )
Clear-Host # clears so the output is nice
# Output
Write-Host "Results: " -ForegroundColor Cyan
Write-Host "Passing Grades: " $pass
Write-Host "Failing Grades: " $fail
Write-Host "Highest Grade:  "  ($grades | Measure-Object -Maximum).maximum # Uses measure object to find the max/min of the array
Write-Host "Lowest Grade:   " ($grades | Measure-Object -Minimum).minimum
} else {                                                                           # if the number is not an integer it displays this to the user
    Write-Host "Invalid entry. Please enter numbers only." -ForegroundColor Red
}
Read-Host "Press enter to exit"             # Going to add this to the end of all scripts, if ran in powershell without this cmdlet, it will just exit at the end of the script, not the user allowing time to read it.