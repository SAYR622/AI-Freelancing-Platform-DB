-- Stored Procedure 1: Register a New AI Project (with OUTPUT parameter)
CREATE OR ALTER PROCEDURE sp_RegisterProject
    @ClientID     INT,
    @ProjectTitle NVARCHAR(150),
    @AICategory   VARCHAR(50),
    @Description  NVARCHAR(500),
    @Budget       DECIMAL(10,2),
    @Deadline     DATE,
    @NewProjectID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Clients WHERE ClientID = @ClientID)
        BEGIN
            RAISERROR('Invalid ClientID: Client does not exist.', 16, 1);
            RETURN;
        END;

        INSERT INTO Projects (ClientID, ProjectTitle, AICategory, Description, Budget, Deadline)
        VALUES (@ClientID, @ProjectTitle, @AICategory, @Description, @Budget, @Deadline);

        SET @NewProjectID = SCOPE_IDENTITY();
        PRINT 'Project registered successfully.';
    END TRY
    BEGIN CATCH
        PRINT 'Error registering project: ' + ERROR_MESSAGE();
    END CATCH
END;
GO

-- Stored Procedure 2: Retrieve Freelancers Based on Required AI Skill
CREATE OR ALTER PROCEDURE sp_GetFreelancersBySkill
    @SkillName     VARCHAR(80),
    @MaxHourlyRate DECIMAL(10,2) = 500.00
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        u.FullName AS FreelancerName,
        s.SkillName,
        s.AICategory,
        fs.ProficiencyLevel,
        fs.YearsUsed,
        f.HourlyRate,
        f.AvgRating,
        f.AvailabilityStatus
    FROM FreelancerSkills fs
    INNER JOIN Freelancers f ON fs.FreelancerID = f.FreelancerID
    INNER JOIN Users u       ON f.FreelancerID  = u.UserID
    INNER JOIN AISkills s    ON fs.SkillID      = s.SkillID
    WHERE s.SkillName LIKE '%' + @SkillName + '%'
      AND f.HourlyRate <= @MaxHourlyRate
    ORDER BY f.AvgRating DESC, f.HourlyRate ASC;
END;
GO

-- Stored Procedure 3: Generate Platform Payment & Revenue Report by AI Category
CREATE OR ALTER PROCEDURE sp_GenerateRevenueReport
    @StartDate DATE = '2026-01-01',
    @EndDate   DATE = '2026-12-31'
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        p.AICategory,
        COUNT(DISTINCT pa.AssignmentID) AS TotalContracts,
        SUM(pa.AgreedAmount) AS TotalContractValue,
        SUM(pa.AmountPaid) AS TotalCollected,
        SUM(pa.OutstandingAmount) AS TotalOutstanding,
        SUM(dbo.fn_CalculatePlatformFee(pa.AmountPaid)) AS RealizedPlatformFees
    FROM ProjectAssignments pa
    INNER JOIN Projects p ON pa.ProjectID = p.ProjectID
    WHERE pa.AssignedDate BETWEEN @StartDate AND @EndDate
    GROUP BY p.AICategory
    HAVING SUM(pa.AgreedAmount) > 0
    ORDER BY TotalCollected DESC;
END;
GO

-- Stored Procedure 4: Submit a Proposal with Project-Status Validation
CREATE OR ALTER PROCEDURE sp_SubmitProposal
    @ProjectID     INT,
    @FreelancerID  INT,
    @BidAmount     DECIMAL(10,2),
    @EstimatedDays INT,
    @CoverLetter   NVARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Projects WHERE ProjectID = @ProjectID AND ProjectStatus = 'Open')
        BEGIN
            RAISERROR('Proposals can only be submitted for Open projects.', 16, 1);
            RETURN;
        END;

        INSERT INTO Proposals (ProjectID, FreelancerID, BidAmount, EstimatedDays, CoverLetter)
        VALUES (@ProjectID, @FreelancerID, @BidAmount, @EstimatedDays, @CoverLetter);

        PRINT 'Proposal submitted successfully!';
    END TRY
    BEGIN CATCH
        PRINT 'Submission failed: ' + ERROR_MESSAGE();
    END CATCH
END;
GO











-- sp_RegisterProject (captures OUTPUT ID)
DECLARE @CreatedID INT;
EXEC sp_RegisterProject
    @ClientID     = 12,
    @ProjectTitle = 'Automated Clinical Note Summarizer',
    @AICategory   = 'Generative AI',
    @Description  = 'Summarize doctor consultations into structured EHR fields.',
    @Budget       = 2700.00,
    @Deadline     = '2027-03-15',
    @NewProjectID = @CreatedID OUTPUT;
SELECT @CreatedID AS NewlyCreatedProjectID;

-- sp_GetFreelancersBySkill
EXEC sp_GetFreelancersBySkill @SkillName = 'YOLO', @MaxHourlyRate = 60.00;

-- sp_GenerateRevenueReport
EXEC sp_GenerateRevenueReport '2026-01-01', '2026-12-31';

-- sp_SubmitProposal
EXEC sp_SubmitProposal 12, 4, 2600.00, 21, 'Experienced in OCR and YOLOv8 identity extraction.';
SELECT * FROM Proposals WHERE ProjectID = 12;
