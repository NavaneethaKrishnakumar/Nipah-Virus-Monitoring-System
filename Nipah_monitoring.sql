use nipah_monitoring;
# List all infected patients
SELECT p.name, c.status
FROM Patients p
INNER JOIN Cases c ON p.patient_id = c.patient_id
WHERE c.status = 'Infected';

# count cases by status
SELECT status, COUNT(*) AS total
FROM Cases
GROUP BY status;
use nipah_monitoring;
# patients with fever
SELECT p.name
FROM Patients p
INNER JOIN Patient_Symptoms ps ON p.patient_id = ps.patient_id
INNER JOIN Symptoms s ON ps.symptom_id = s.symptom_id
WHERE s.symptom_name = 'Fever';

# Cases in Kozhikode hospitals
SELECT h.hospital_name, COUNT(*) AS total_cases
FROM Cases c
INNER JOIN Hospitals h ON c.hospital_id = h.hospital_id
WHERE h.city = 'Kozhikode'
GROUP BY h.hospital_name;

# Diseased patients details
SELECT p.name, p.age, p.city
FROM Patients p
INNER JOIN Cases c ON p.patient_id = c.patient_id
WHERE c.status = 'Deceased';

# patients with hospital names
SELECT p.name, h.hospital_name
FROM Patients p
INNER JOIN Cases c ON p.patient_id = c.patient_id
INNER JOIN Hospitals h ON c.hospital_id = h.hospital_id;

# All patients including those without cases
SELECT p.name, c.status
FROM Patients p
LEFT JOIN Cases c ON p.patient_id = c.patient_id;

use nipah_monitoring;
# All cases even if patient data missing
SELECT p.name, c.status
FROM Patients p
RIGHT JOIN Cases c ON p.patient_id = c.patient_id;

# Patients from same city
SELECT p1.name AS Patient1, p2.name AS Patient2, p1.city
FROM Patients p1
INNER JOIN Patients p2 
ON p1.city = p2.city AND p1.patient_id <> p2.patient_id;

# count patients per city
SELECT city, COUNT(*) AS total_patients
FROM Patients
GROUP BY city;

# Cities with more than one patient
SELECT city, COUNT(*) AS total_patients
FROM Patients
GROUP BY city
HAVING COUNT(*) > 1;

# patients sorted by age
SELECT name, age
FROM Patients
ORDER BY age DESC;

# Sort cases by test date
SELECT p.name, c.test_date
FROM Patients p
INNER JOIN Cases c ON p.patient_id = c.patient_id
ORDER BY c.test_date;

# total case per hospital
SELECT h.hospital_name, COUNT(*) AS total_cases
FROM Cases c
JOIN Hospitals h ON c.hospital_id = h.hospital_id
GROUP BY h.hospital_name;

# hospitals with more than one case
SELECT h.hospital_name, COUNT(*) AS total_cases
FROM Cases c
JOIN Hospitals h ON c.hospital_id = h.hospital_id
GROUP BY h.hospital_name
HAVING COUNT(*) > 1;

# Patients with symptoms
SELECT p.name, s.symptom_name
FROM Patients p
JOIN Patient_Symptoms ps ON p.patient_id = ps.patient_id
JOIN Symptoms s ON ps.symptom_id = s.symptom_id;

# patients without system
SELECT p.name
FROM Patients p
LEFT JOIN Patient_Symptoms ps 
ON p.patient_id = ps.patient_id
WHERE ps.patient_id IS NULL;

# total number of symptoms per patient
SELECT p.name, COUNT(ps.symptom_id) AS total_symptoms
FROM Patients p
JOIN Patient_Symptoms ps ON p.patient_id = ps.patient_id
GROUP BY p.name
ORDER BY total_symptoms DESC;

# number of infected person per city
SELECT p.city, COUNT(*) AS infected_count
FROM Patients p
JOIN Cases c ON p.patient_id = c.patient_id
WHERE c.status = 'Infected'
GROUP BY p.city
HAVING COUNT(*) >= 1;

# Hospital-wise recovered cases sorted descending
SELECT h.hospital_name, COUNT(*) AS recovered_cases
FROM Hospitals h
JOIN Cases c ON h.hospital_id = c.hospital_id
WHERE c.status = 'Recovered'
GROUP BY h.hospital_name
ORDER BY recovered_cases DESC;