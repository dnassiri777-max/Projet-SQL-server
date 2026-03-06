select  p.PatientNumber,
        p.FirstName,
        p.LastName,
        p.PatientGender,
        p.PatientAge,
        p.Email,
        p.City,
        p.[State],

        l.LocationName , 
        ds.[Date] as DateService, 
        ds.[Year] as YearService,
        ds.[Month] as MonthService,
        ds.[DayName] as DayService,
        dp.[Date] as DatePosting,

        ph.ProviderName ,
        ph.ProviderSpecialty,
        ph.ProviderFTE,
        f.CPTUnits, 
        f.GrossCharge,
        cpt.CptCode,
        cpt.CptDesc,
        cpt.CptGrouping,
        diag.DiagnosisCode,
        diag.DiagnosisCodeDescription,
        diag.DiagnosisCodeGroup ,
        tr.TransactionType,
        tr.[Transaction],
        tr.AdjustmentReason,
        pay.PayerName,
        f.Payment,
        f.Adjustment,
        f.AR

       from FactTable f join dimPatient p on f.dimPatientPK = p.dimPatientPK 

       join dimLocation l on f.dimLocationPK  =  l.dimLocationPK

       join dimDate ds on f.dimDateServicePK = ds.dimDatePostPK 

       join dimDate dp on f.dimDatePostPK  = dp.dimDatePostPK 

       join dimPhysician ph on f.dimPhysicianPK = ph.dimPhysicianPK 

       join dimCptCode cpt on f.dimCPTCodePK =cpt.dimCPTCodePK

       join dimDiagnosisCode diag on f.dimDiagnosisCodePK =diag.dimDiagnosisCodePK

       join dimTransaction tr on f.dimTransactionPK = tr.dimTransactionPK

       join dimPayer pay on f.dimPayerPK = pay.dimPayerPK

       WHERE
    p.PatientNumber = 21384136
