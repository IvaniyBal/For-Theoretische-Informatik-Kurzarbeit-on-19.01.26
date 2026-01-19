BEGIN TRANSACTION;

CREATE TABLE Lehrer (Name VARCHAR(10) PRIMARY KEY, Fach1 VARCHAR(10) NOT NULL, Fach2 VARCHAR(10));
INSERT INTO Lehrer VALUES ('Alb','Mathe','Physik');
INSERT INTO Lehrer VALUES ('Hei','Physik','Info');
INSERT INTO Lehrer VALUES ('Pen','ETech',NULL);
INSERT INTO Lehrer VALUES ('Wei','Mathe','Physik');
INSERT INTO Lehrer VALUES ('Wol','Mathe','Info');

CREATE TABLE Student (MatrNr INTEGER PRIMARY KEY, Name VARCHAR(10) NOT NULL, Kurs VARCHAR(10));
INSERT INTO Student VALUES (70102,'Bijelic','T-0701');
INSERT INTO Student VALUES (70109,'Golemi','T-0701');
INSERT INTO Student VALUES (70110,'Hassanain','T-0701');
INSERT INTO Student VALUES (70111,'Huang','T-0701');
INSERT INTO Student VALUES (70112,'Kaya','T-0701');
INSERT INTO Student VALUES (70117,'Moudafi','T-0701');
INSERT INTO Student VALUES (70201,'AlBtoush','T-0702');
INSERT INTO Student VALUES (70215,'Prifti','T-0702');
INSERT INTO Student VALUES (70220,'Yilmaz','T-0702');

CREATE TABLE prueft (Name VARCHAR(10) REFERENCES Lehrer(Name), MatrNr INTEGER REFERENCES Student(MatrNr), Fach VARCHAR(10), Note INTEGER CHECK (Note IN (1,2,3,4,5,6)), PRIMARY KEY (Name,MatrNr,Fach));

INSERT INTO prueft VALUES ('Hei',70215,'Info',1);
INSERT INTO prueft VALUES ('Alb',70215,'Mathe',6);
INSERT INTO prueft VALUES ('Wei',70215,'Physik',2);
INSERT INTO prueft VALUES ('Wei',70111,'Physik',3);
INSERT INTO prueft VALUES ('Hei',70201,'Info',2);
INSERT INTO prueft VALUES ('Hei',70202,'Info',3);

COMMIT;