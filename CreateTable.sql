CREATE TABLE Student(
 StudentNumber VARCHAR(20),
 StudentName VARCHAR(30)NOT NULL
 PRIMARY KEY (StudentNumber)
);

CREATE TABLE Practical(
 PracticalID int,
 PracticalNumber int NOT NULL,
 PRIMARY KEY (PracticalID)
);

CREATE TABLE Marksheet(
 MarksheetID int,
 M_practicalID int NOT NULL UNIQUE,
 PRIMARY KEY(MarksheetID),
 FOREIGN KEY(M_practicalID) REFERENCES Practical(PracticalID)
);

CREATE TABLE StudentMarksheet(
 SM_StudentNumber VARCHAR(20),
 SM_MarksheetID int,
 Submitted VARCHAR(5) not null,
 Mark DECIMAL(5,3),
 PRIMARY KEY (SM_StudentNumber,SM_MarksheetID),
 FOREIGN KEY(SM_StudentNumber) REFERENCES student(StudentNumber),
 FOREIGN KEY (SM_MarksheetID) REFERENCES Marksheet(MarksheetID),
);


