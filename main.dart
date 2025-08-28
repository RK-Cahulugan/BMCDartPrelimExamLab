import 'dart:io'; 


void main() {
    // This is where to get the user input name and grades
    try{
        print("Enter your name : ");
    String? firstname = stdin.readLineSync(); 

    print("Enter your Assignment score (0-100) : ");
    double? assignmentscore = double.parse(stdin.readLineSync()!);

    print("Enter your Midterm score (0-100) : ");
     double? midtermscore = double.parse(stdin.readLineSync()!);

    print("Enter your Final score (0-100) : "); 
     double? finalscore = double.parse(stdin.readLineSync()!);

    // This is where the computation of all the grade
    double finalgrade =  (assignmentscore * 0.2) + (midtermscore * 0.3) + (finalscore * 0.5);

    // This is for error if the final grade is greater than zero it should be invalid 
    if(finalgrade > 100) {
        print("Invalid the maximum grade is 100");
    }
    // This is the condition where student get the result if they pass or not
    else if (finalgrade >= 60 ) {
        print("Name : ${firstname}");
        print("Your Grade : ${finalgrade}");
        print("You Passed!");
    }
    else{
        print("Name : ${firstname}");
        print("Your Grade : ${finalgrade}");
        print("You Failed!");
    }
    } 
    catch (e) {
        print("Error: Please Enter valid number");

    }

}