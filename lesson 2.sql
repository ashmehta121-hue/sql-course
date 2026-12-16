CREATE TABLE #MyPatientStay(
    [PatientId] [int] NOT NULL,
    [AdmittedDate] [date] NOT NULL,
    [Hospital] [varchar](50) NOT NULL,
    [Ward] [varchar](50) NOT NULL,
    [Tariff] [float] NOT NULL,
    [Ethnicity] [varchar](50) NULL,
    [DischargeDate] [date] NULL
) ON [PRIMARY]
GO
 
select * from #MyPatientStay
 

 INSERT INTO #MyPatientStay (
    [PatientId],
    [AdmittedDate],
    [Hospital],
    [Ward],
    [Tariff],
    [Ethnicity],
    [DischargeDate]
)
SELECT
    [PatientId],
    [AdmittedDate],
    [Hospital],
    [Ward],
    [Tariff],
    [Ethnicity],
    [DischargeDate]
FROM PatientStay
WHERE [Hospital] = 'Kingston';

CREATE INDEX IX_MyPatientStay_Ward
ON #MyPatientStay ([Ward]);

EXEC tempdb..sys.sp_help N'#MyPatientStay';

EXEC tempdb..sp_help '#MyPatientStay';



