-- Trigger 1: Auto-update Project & Proposal statuses when a Freelancer is assigned
CREATE OR ALTER TRIGGER trg_AfterInsert_ProjectAssignment
ON ProjectAssignments
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE p
    SET p.ProjectStatus = 'In Progress'
    FROM Projects p
    INNER JOIN inserted i ON p.ProjectID = i.ProjectID;

    UPDATE pr
    SET pr.ProposalStatus = 'Accepted'
    FROM Proposals pr
    INNER JOIN inserted i ON pr.ProposalID = i.ProposalID;

    UPDATE pr
    SET pr.ProposalStatus = 'Rejected'
    FROM Proposals pr
    INNER JOIN inserted i ON pr.ProjectID = i.ProjectID
    WHERE pr.ProposalID <> i.ProposalID
      AND pr.ProposalStatus = 'Pending';

    PRINT 'Trigger Executed: Project status updated to In Progress and proposals reconciled.';
END;
GO

-- Trigger 2: Prevent overpayment & update AmountPaid / OutstandingAmount
CREATE OR ALTER TRIGGER trg_AfterInsert_Payment
ON Payments
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM ProjectAssignments pa
        INNER JOIN (
            SELECT AssignmentID, SUM(Amount) AS NewPaid
            FROM inserted
            WHERE PaymentStatus = 'Completed'
            GROUP BY AssignmentID
        ) i ON pa.AssignmentID = i.AssignmentID
        WHERE i.NewPaid > pa.OutstandingAmount
    )
    BEGIN
        RAISERROR('Payment rejected: Amount exceeds the remaining OutstandingAmount.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    UPDATE pa
    SET pa.AmountPaid        = pa.AmountPaid + i.NewPaid,
        pa.OutstandingAmount = pa.OutstandingAmount - i.NewPaid
    FROM ProjectAssignments pa
    INNER JOIN (
        SELECT AssignmentID, SUM(Amount) AS NewPaid
        FROM inserted
        WHERE PaymentStatus = 'Completed'
        GROUP BY AssignmentID
    ) i ON pa.AssignmentID = i.AssignmentID;

    PRINT 'Trigger Executed: Assignment payment totals and outstanding balance updated.';
END;
GO

-- Trigger 3: Auto-recalculate Freelancer AvgRating when a Review is inserted
CREATE OR ALTER TRIGGER trg_AfterInsert_Review
ON Reviews
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE f
    SET f.AvgRating = ISNULL((
        SELECT CAST(AVG(CAST(r.Rating AS DECIMAL(4,2))) AS DECIMAL(3,2))
        FROM Reviews r
        WHERE r.RevieweeID = f.FreelancerID
    ), 0.00)
    FROM Freelancers f
    INNER JOIN inserted i ON f.FreelancerID = i.RevieweeID;

    PRINT 'Trigger Executed: Freelancer average rating recalculated.';
END;
GO








-- Assign Project 11 to Freelancer 1 (Proposal 13)
INSERT INTO ProjectAssignments (ProjectID, FreelancerID, ProposalID, AgreedAmount, AmountPaid, OutstandingAmount)
VALUES (11, 1, 13, 2300.00, 0.00, 2300.00);

SELECT ProjectID, ProjectTitle, ProjectStatus FROM Projects WHERE ProjectID = 11;
SELECT ProposalID, FreelancerID, ProposalStatus FROM Proposals WHERE ProjectID = 11;

-- Add $800 payment installment to Assignment 7
INSERT INTO Payments (AssignmentID, ClientID, Amount, PaymentMethod, PaymentStatus, TransactionRef)
VALUES (7, 18, 800.00, 'Escrow', 'Completed', 'TXN-2026-0013');

SELECT AssignmentID, AgreedAmount, AmountPaid, OutstandingAmount
FROM ProjectAssignments WHERE AssignmentID = 7;

-- Add 5-star review for Freelancer 7 on Assignment 7
INSERT INTO Reviews (AssignmentID, ReviewerID, RevieweeID, Rating, Comment)
VALUES (7, 18, 7, 5, 'Strong interim forecast deliverables.');

SELECT FreelancerID, AvgRating FROM Freelancers WHERE FreelancerID = 7;
