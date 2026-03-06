-- 1 Nombre de lignes avec charge brute > 100 $
SELECT COUNT(*) AS Nombre_de_lignes
FROM FactTable
WHERE GrossCharge > 100;


-- 2 Nombre de patients uniques
SELECT COUNT(DISTINCT dimPatientPK) AS Patients_uniques
FROM FactTable;


-- 3 Nombre de codes CPT par groupe
SELECT CPTCode, COUNT(*) AS Nombre_de_codes
FROM dimCptCode
GROUP BY CPTCode;


-- 4 Nombre de médecins ayant soumis une réclamation Medicare
SELECT COUNT(DISTINCT f.dimPhysicianPK) AS Nombre_medecins
FROM FactTable f
JOIN dimPayer p
ON f.dimPayerPK = p.dimPayerPK
WHERE p.PayerName = 'Medicare';


-- 5 Codes CPT avec plus de 100 unités
SELECT COUNT(*) AS CPTCodeCount
FROM (
    SELECT 
        cpt.cptCode,
        SUM(f.CPTUnits) AS TotalUnits
    FROM FactTable f
    JOIN dimCptCode cpt ON f.dimCPTCodePK = cpt.dimCPTCodePK
    GROUP BY cpt.cptCode
    HAVING SUM(f.CPTUnits) > 100
) AS subquery;


-- 6 Spécialité médicale ayant reçu le plus de paiements
SELECT TOP 1
p.ProviderSpecialty,
SUM(f.Payment) AS Total_Payment
FROM FactTable f
JOIN dimPhysician p
ON f.dimPhysicianPK = p.dimPhysicianPK
GROUP BY p.ProviderSpecialty
ORDER BY Total_Payment DESC;


-- 7 Unités CPT pour diagnostics commençant par J
SELECT SUM(f.CPTUnits) AS Total_units
FROM FactTable f
JOIN dimDiagnosisCode d
ON f.dimDiagnosisCodePK = d.dimDiagnosisCodePK
WHERE d.DiagnosisCode LIKE 'J%';


-- 8 Rapport démographique des patients
SELECT
FirstName,
LastName,
Email,
PatientAge,
City,
State,
CASE
WHEN PatientAge < 18 THEN 'Moins de 18'
WHEN PatientAge BETWEEN 18 AND 65 THEN '18-65'
ELSE 'Plus de 65'
END AS AgeGroup
FROM dimPatient;


-- 9 Analyse des charges, paiements et ajustements par médecin
SELECT
p.ProviderName,
SUM(f.GrossCharge) AS TotalCharges,
SUM(f.Payment) AS TotalPayments,
SUM(f.Adjustment) AS TotalAdjustments
FROM FactTable f
JOIN dimPhysician p
ON f.dimPhysicianPK = p.dimPhysicianPK
GROUP BY p.ProviderName;


-- 10 Analyse par type de transaction
SELECT
t.TransactionType,
SUM(f.GrossCharge) AS TotalCharges,
SUM(f.Payment) AS TotalPayments,
SUM(f.Adjustment) AS TotalAdjustments
FROM FactTable f
JOIN dimTransaction t
ON f.dimTransactionPK = t.dimTransactionPK
GROUP BY t.TransactionType;