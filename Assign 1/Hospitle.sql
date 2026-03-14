CREATE TABLE PatientRecords (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    BloodGroup VARCHAR(5),
    MedicalHistory TEXT,
    CreditCardNumber VARCHAR(20),
    BillingAddress VARCHAR(200)
);

INSERT INTO PatientRecords 
(PatientID, Name, BloodGroup, MedicalHistory, CreditCardNumber, BillingAddress)
VALUES
(1, 'Ali Khan', 'A+', 'Diabetes', '1234-5678-9876-1111', 'Lahore'),
(2, 'Sara Ahmed', 'B-', 'Asthma', '2222-3333-4444-5555', 'Karachi'),
(3, 'Ahmed Raza', 'O+', 'Heart Disease', '6666-7777-8888-9999', 'Islamabad'),
(4, 'Fatima Noor', 'AB+', 'Blood Pressure', '1111-2222-3333-4444', 'Lahore');

SELECT * FROM PatientRecords;

CREATE VIEW ReceptionistView AS
SELECT Name, BloodGroup
FROM PatientRecords;

SELECT * FROM ReceptionistView;