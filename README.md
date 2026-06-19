# Nipah Virus Monitoring System
The Nipah Virus Monitoring System is a database-driven application designed to store, manage, and analyze information related to patients affected by Nipah Virus infection. It helps healthcare authorities track the spread of the disease, monitor patient conditions, and support timely decision-making. 20+ queries have been used to analyse data.
The main objective of this system is to:
Maintain records of infected patients
Track hospital admissions and case status
Record symptoms observed in patients
Analyze data to understand disease patterns and spread.
Key Components (Tables)
1. Patients
Stores personal details of patients:
Patient ID (Primary Key)
Name, Age, Gender
City
Admission Date
2. Hospitals
Contains hospital information:
Hospital ID (Primary Key)
Hospital Name
City
Cases
3.Tracks infection details:
Case ID (Primary Key)
Patient ID (Foreign Key)
Hospital ID (Foreign Key)
Status (Infected, Recovered, Deceased)
Test Date
This table links patients and hospitals using foreign keys
4. Symptoms
Stores list of symptoms:
Symptom ID (Primary Key)
Symptom Name (Fever, Cough, etc.)
5. Patient_Symptoms
Manages many-to-many relationship:
Links patients with multiple symptoms
Features of the System:
Efficient data storage and retrieval
Supports SQL queries for analysis
Helps identify:
High-risk areas
Most common symptoms
Recovery and death rates




)

because it directly identifies the best-performing crops based on productivity.
