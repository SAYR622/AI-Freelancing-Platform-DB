-- UDF 1: Calculate 10% Platform Service Fee on any project or service amount
CREATE OR ALTER FUNCTION dbo.fn_CalculatePlatformFee (@Amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN CAST(@Amount * 0.10 AS DECIMAL(10,2));
END;
GO

-- UDF 2: Calculate Freelancer Average Rating dynamically from Reviews
CREATE OR ALTER FUNCTION dbo.fn_GetFreelancerAvgRating (@FreelancerID INT)
RETURNS DECIMAL(3,2)
AS
BEGIN
    DECLARE @Avg DECIMAL(3,2);
    SELECT @Avg = ISNULL(AVG(CAST(Rating AS DECIMAL(4,2))), 0.00)
    FROM Reviews
    WHERE RevieweeID = @FreelancerID;
    RETURN @Avg;
END;
GO

-- UDF 3: Calculate Live Outstanding Balance for a Project Assignment
CREATE OR ALTER FUNCTION dbo.fn_CalculateOutstandingBalance (@AssignmentID INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Agreed DECIMAL(10,2), @Paid DECIMAL(10,2);

    SELECT @Agreed = AgreedAmount
    FROM ProjectAssignments
    WHERE AssignmentID = @AssignmentID;

    SELECT @Paid = ISNULL(SUM(Amount), 0.00)
    FROM Payments
    WHERE AssignmentID = @AssignmentID
      AND PaymentStatus = 'Completed';

    RETURN ISNULL(@Agreed - @Paid, 0.00);
END;
GO










SELECT 
    ServiceID,
    ServiceTitle,
    BasePrice,
    dbo.fn_CalculatePlatformFee(BasePrice) AS PlatformFee10Pct
FROM AIServices;



SELECT 
    FreelancerID,
    HourlyRate,
    AvgRating AS StoredRating,
    dbo.fn_GetFreelancerAvgRating(FreelancerID) AS LiveAvgRating
FROM Freelancers;



SELECT 
    AssignmentID,
    AgreedAmount,
    AmountPaid,
    dbo.fn_CalculateOutstandingBalance(AssignmentID) AS VerifiedBalance
FROM ProjectAssignments;
