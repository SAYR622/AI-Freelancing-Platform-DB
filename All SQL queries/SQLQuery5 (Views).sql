-- View 1: Freelancer Project Summary
CREATE OR ALTER VIEW vw_FreelancerProjectSummary
AS
SELECT
    f.FreelancerID,
    u.FullName AS FreelancerName,
    f.HourlyRate,
    f.ExperienceYears,
    dbo.fn_GetFreelancerAvgRating(f.FreelancerID) AS LiveAvgRating,
    COUNT(pa.AssignmentID) AS TotalAssignedProjects,
    SUM(CASE WHEN pa.AssignmentStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedProjects,
    ISNULL(SUM(pa.AgreedAmount), 0.00) AS TotalContractValue
FROM Freelancers f
INNER JOIN Users u ON f.FreelancerID = u.UserID
LEFT OUTER JOIN ProjectAssignments pa ON f.FreelancerID = pa.FreelancerID
GROUP BY f.FreelancerID, u.FullName, f.HourlyRate, f.ExperienceYears;
GO

-- View 2: Project Payment & Platform Fee Summary
CREATE OR ALTER VIEW vw_ProjectPaymentSummary
AS
SELECT
    p.ProjectID,
    p.ProjectTitle,
    p.AICategory,
    c.OrganizationName AS ClientOrganization,
    uf.FullName AS AssignedFreelancer,
    pa.AgreedAmount,
    dbo.fn_CalculatePlatformFee(pa.AgreedAmount) AS PlatformFee,
    pa.AmountPaid,
    pa.OutstandingAmount,
    pa.AssignmentStatus
FROM ProjectAssignments pa
INNER JOIN Projects p ON pa.ProjectID    = p.ProjectID
INNER JOIN Clients c  ON p.ClientID      = c.ClientID
INNER JOIN Users uf   ON pa.FreelancerID = uf.UserID;
GO

-- View 3: AI Service Catalog Report
CREATE OR ALTER VIEW vw_AIServiceCatalogReport
AS
SELECT
    s.ServiceID,
    s.ServiceTitle,
    s.AICategory,
    u.FullName AS ProviderName,
    f.AvgRating,
    s.BasePrice,
    dbo.fn_CalculatePlatformFee(s.BasePrice) AS EstimatedPlatformFee,
    s.DeliveryDays
FROM AIServices s
INNER JOIN Freelancers f ON s.FreelancerID = f.FreelancerID
INNER JOIN Users u       ON f.FreelancerID = u.UserID
WHERE s.IsActive = 1;
GO









SELECT * FROM vw_FreelancerProjectSummary;

SELECT * FROM vw_ProjectPaymentSummary;

SELECT * FROM vw_AIServiceCatalogReport;