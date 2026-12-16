/*
 Tally Tables Exercise

 The temporary table, #PatientAdmission, has values for dates between the 1st and 8th January 2026 inclusive
 But not all dates are present

AI prompt to help get started:

 Act as a SQL expert.   
 A table #PatientAdmission with columns AdmittedDate DATE (PK) and NumAdmissions INT  
 should have rows with contiguous dates from the earliest date (say 1 Jan 2026) 
 and the latest date (say 31 Dec 2026) 
 There should be no gaps. How do I list any gaps?
 I have a Tally table with column N with values between 1 and 10000.  Please use that in your response
 */

DROP TABLE IF EXISTS #PatientAdmission;
CREATE TABLE #PatientAdmission (AdmittedDate DATE, NumAdmissions INT);
INSERT INTO #PatientAdmission (AdmittedDate, NumAdmissions) VALUES ('2026-01-01', 50);
INSERT INTO #PatientAdmission (AdmittedDate, NumAdmissions) VALUES ('2026-01-02', 60);
INSERT INTO #PatientAdmission (AdmittedDate, NumAdmissions) VALUES ('2026-01-03', 40);
INSERT INTO #PatientAdmission (AdmittedDate, NumAdmissions) VALUES ('2026-01-05', 20);
INSERT INTO #PatientAdmission (AdmittedDate, NumAdmissions) VALUES ('2026-01-07', 60);
INSERT INTO #PatientAdmission (AdmittedDate, NumAdmissions) VALUES ('2026-01-08', 50);
SELECT * FROM #PatientAdmission;


SELECT
    N,
    DATEADD(DAY, N-1, '2026-01-01') as Date
FROM Tally
where N <= 8
 
 
WITH TallyDates AS
(
SELECT
    N,
    DATEADD(DAY, N-1, '2026-01-01') as Date
FROM Tally t
where N <= 8)
select * from TallyDates td LEFT JOIN #PatientAdmission pa on td.[Date] = pa.AdmittedDate
WHERE pa.AdmittedDate IS NULL
 
 WITH TallyDates AS
(
SELECT
    N,
    DATEADD(DAY, N-1, '2026-01-01') as Date
FROM Tally t
where N <= 8)
select * from TallyDates td
where td.[Date] NOT IN (SELECT AdmittedDate FROM #PatientAdmission)
 
 