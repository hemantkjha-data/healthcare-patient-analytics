-- Q1: Department performance summary
SELECT department, COUNT(*) AS patients,
       ROUND(AVG(length_of_stay_days),2) AS avg_los,
       ROUND(AVG(treatment_cost_inr)) AS avg_cost_inr,
       ROUND(100.0*AVG(readmitted_30d),2) AS readmission_pct
FROM patients GROUP BY department ORDER BY readmission_pct DESC;
-- Q2: Readmission by age band
SELECT CASE WHEN age < 18 THEN '0-17' WHEN age < 40 THEN '18-39'
            WHEN age < 60 THEN '40-59' ELSE '60+' END AS age_band,
       COUNT(*) AS patients, ROUND(100.0*AVG(readmitted_30d),2) AS readmission_pct
FROM patients GROUP BY age_band ORDER BY age_band;
-- Q3: Monthly admissions in 2025
SELECT strftime('%Y-%m', admission_date) AS month, COUNT(*) AS admissions
FROM patients WHERE admission_date >= '2025-01-01' GROUP BY month ORDER BY month;
-- Q4: Insurance mix and average bill
SELECT insurance_type, COUNT(*) AS patients,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM patients),1) AS pct_patients,
       ROUND(AVG(treatment_cost_inr)) AS avg_cost_inr
FROM patients GROUP BY insurance_type ORDER BY patients DESC;
-- Q5: High-cost cases (bill above 2x hospital average) by department
SELECT department, COUNT(*) AS high_cost_cases
FROM patients WHERE treatment_cost_inr > 2*(SELECT AVG(treatment_cost_inr) FROM patients)
GROUP BY department ORDER BY high_cost_cases DESC;
-- Q6: Readmission by comorbidity count
SELECT comorbidities, COUNT(*) AS patients,
       ROUND(100.0*AVG(readmitted_30d),2) AS readmission_pct,
       ROUND(AVG(length_of_stay_days),2) AS avg_los
FROM patients GROUP BY comorbidities ORDER BY comorbidities;
-- Q7: Outcome breakdown
SELECT outcome, COUNT(*) AS patients, ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM patients),1) AS pct
FROM patients GROUP BY outcome ORDER BY patients DESC;