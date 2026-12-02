-- ============================================================================
-- PUSL2019: AI Projects and Services Freelancing Platform
-- Target DBMS: Microsoft SQL Server (T-SQL)
-- ============================================================================

CREATE DATABASE AIFreelanceDB;
GO

USE AIFreelanceDB;
GO

-- 1. Superclass Table: Users
CREATE TABLE Users (
    UserID        INT IDENTITY(1,1),
    FullName      NVARCHAR(100) NOT NULL,
    Email         VARCHAR(120)  NOT NULL,
    PasswordHash  VARCHAR(255)  NOT NULL,
    UserRole      VARCHAR(20)   NOT NULL,
    AccountStatus VARCHAR(20)   NOT NULL CONSTRAINT df_Users_Status DEFAULT ('Active'),
    CreatedAt     DATETIME      NOT NULL CONSTRAINT df_Users_CreatedAt DEFAULT (GETDATE()),
    CONSTRAINT pk_Users PRIMARY KEY (UserID),
    CONSTRAINT uq_Users_Email UNIQUE (Email),
    CONSTRAINT chk_Users_Role CHECK (UserRole IN ('Freelancer', 'Client', 'Admin')),
    CONSTRAINT chk_Users_Status CHECK (AccountStatus IN ('Active', 'Suspended', 'Inactive'))
);

-- 2. Multivalued Attribute Table: UserContacts
CREATE TABLE UserContacts (
    UserID    INT         NOT NULL,
    ContactNo VARCHAR(20) NOT NULL,
    CONSTRAINT pk_UserContacts PRIMARY KEY (UserID, ContactNo),
    CONSTRAINT fk_UserContacts_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 3. Subclass Table: Freelancers (IS-A User)
CREATE TABLE Freelancers (
    FreelancerID       INT           NOT NULL,
    Bio                NVARCHAR(500) NULL,
    HourlyRate         DECIMAL(10,2) NOT NULL,
    ExperienceYears    INT           NOT NULL,
    PortfolioURL       VARCHAR(255)  NULL,
    AvgRating          DECIMAL(3,2)  NOT NULL CONSTRAINT df_Freelancers_Rating DEFAULT (0.00),
    AvailabilityStatus VARCHAR(20)   NOT NULL CONSTRAINT df_Freelancers_Avail DEFAULT ('Available'),
    CONSTRAINT pk_Freelancers PRIMARY KEY (FreelancerID),
    CONSTRAINT fk_Freelancers_Users FOREIGN KEY (FreelancerID) REFERENCES Users(UserID),
    CONSTRAINT chk_Freelancers_Rate CHECK (HourlyRate > 0),
    CONSTRAINT chk_Freelancers_Exp CHECK (ExperienceYears >= 0),
    CONSTRAINT chk_Freelancers_Rating CHECK (AvgRating BETWEEN 0.00 AND 5.00),
    CONSTRAINT chk_Freelancers_Avail CHECK (AvailabilityStatus IN ('Available', 'Busy', 'Unavailable'))
);

-- 4. Subclass Table: Clients (IS-A User)
CREATE TABLE Clients (
    ClientID         INT           NOT NULL,
    OrganizationName NVARCHAR(120) NOT NULL,
    Industry         VARCHAR(80)   NOT NULL,
    City             VARCHAR(60)   NOT NULL CONSTRAINT df_Clients_City DEFAULT ('Colombo'),
    Country          VARCHAR(60)   NOT NULL CONSTRAINT df_Clients_Country DEFAULT ('Sri Lanka'),
    CONSTRAINT pk_Clients PRIMARY KEY (ClientID),
    CONSTRAINT fk_Clients_Users FOREIGN KEY (ClientID) REFERENCES Users(UserID)
);

-- 5. Entity Table: AISkills
CREATE TABLE AISkills (
    SkillID     INT           IDENTITY(1,1),
    SkillName   VARCHAR(80)   NOT NULL,
    AICategory  VARCHAR(50)   NOT NULL,
    Description NVARCHAR(255) NULL,
    CONSTRAINT pk_AISkills PRIMARY KEY (SkillID),
    CONSTRAINT uq_AISkills_Name UNIQUE (SkillName),
    CONSTRAINT chk_AISkills_Cat CHECK (AICategory IN (
        'Machine Learning', 'Deep Learning', 'Natural Language Processing',
        'Computer Vision', 'Generative AI', 'Data Analytics'
    ))
);

-- 6. M:N Bridge Table: FreelancerSkills
CREATE TABLE FreelancerSkills (
    FreelancerID     INT         NOT NULL,
    SkillID          INT         NOT NULL,
    ProficiencyLevel VARCHAR(20) NOT NULL,
    YearsUsed        INT         NOT NULL,
    CONSTRAINT pk_FreelancerSkills PRIMARY KEY (FreelancerID, SkillID),
    CONSTRAINT fk_FS_Freelancer FOREIGN KEY (FreelancerID) REFERENCES Freelancers(FreelancerID),
    CONSTRAINT fk_FS_Skill FOREIGN KEY (SkillID) REFERENCES AISkills(SkillID),
    CONSTRAINT chk_FS_Prof CHECK (ProficiencyLevel IN ('Beginner', 'Intermediate', 'Expert')),
    CONSTRAINT chk_FS_Years CHECK (YearsUsed >= 0)
);

-- 7. Entity Table: AIServices
CREATE TABLE AIServices (
    ServiceID    INT           IDENTITY(1,1),
    FreelancerID INT           NOT NULL,
    ServiceTitle NVARCHAR(120) NOT NULL,
    AICategory   VARCHAR(50)   NOT NULL,
    BasePrice    DECIMAL(10,2) NOT NULL,
    DeliveryDays INT           NOT NULL,
    Description  NVARCHAR(400) NULL,
    IsActive     BIT           NOT NULL CONSTRAINT df_AIServices_Active DEFAULT (1),
    CONSTRAINT pk_AIServices PRIMARY KEY (ServiceID),
    CONSTRAINT fk_AIServices_Freelancer FOREIGN KEY (FreelancerID) REFERENCES Freelancers(FreelancerID),
    CONSTRAINT chk_AIServices_Cat CHECK (AICategory IN (
        'Machine Learning', 'Deep Learning', 'Natural Language Processing',
        'Computer Vision', 'Generative AI', 'Data Analytics'
    )),
    CONSTRAINT chk_AIServices_Price CHECK (BasePrice > 0),
    CONSTRAINT chk_AIServices_Days CHECK (DeliveryDays > 0)
);

-- 8. Entity Table: Projects
CREATE TABLE Projects (
    ProjectID     INT           IDENTITY(1,1),
    ClientID      INT           NOT NULL,
    ProjectTitle  NVARCHAR(150) NOT NULL,
    AICategory    VARCHAR(50)   NOT NULL,
    Description   NVARCHAR(500) NOT NULL,
    Budget        DECIMAL(10,2) NOT NULL,
    Deadline      DATE          NOT NULL,
    ProjectStatus VARCHAR(20)   NOT NULL CONSTRAINT df_Projects_Status DEFAULT ('Open'),
    PostedDate    DATE          NOT NULL CONSTRAINT df_Projects_Posted DEFAULT (CAST(GETDATE() AS DATE)),
    CONSTRAINT pk_Projects PRIMARY KEY (ProjectID),
    CONSTRAINT fk_Projects_Client FOREIGN KEY (ClientID) REFERENCES Clients(ClientID),
    CONSTRAINT chk_Projects_Cat CHECK (AICategory IN (
        'Machine Learning', 'Deep Learning', 'Natural Language Processing',
        'Computer Vision', 'Generative AI', 'Data Analytics'
    )),
    CONSTRAINT chk_Projects_Budget CHECK (Budget > 0),
    CONSTRAINT chk_Projects_Status CHECK (ProjectStatus IN ('Open', 'In Progress', 'Completed', 'Cancelled'))
);

-- 9. Weak Entity Table: ProjectRequirements
CREATE TABLE ProjectRequirements (
    ProjectID         INT           NOT NULL,
    ReqNumber         INT           NOT NULL,
    SkillID           INT           NOT NULL,
    RequirementDetail NVARCHAR(255) NOT NULL,
    PriorityLevel     VARCHAR(20)   NOT NULL CONSTRAINT df_ProjReq_Priority DEFAULT ('Mandatory'),
    CONSTRAINT pk_ProjectRequirements PRIMARY KEY (ProjectID, ReqNumber),
    CONSTRAINT fk_ProjReq_Project FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID) ON DELETE CASCADE,
    CONSTRAINT fk_ProjReq_Skill FOREIGN KEY (SkillID) REFERENCES AISkills(SkillID),
    CONSTRAINT chk_ProjReq_Num CHECK (ReqNumber > 0),
    CONSTRAINT chk_ProjReq_Priority CHECK (PriorityLevel IN ('Mandatory', 'Preferred', 'Optional'))
);

-- 10. Entity Table: Proposals
CREATE TABLE Proposals (
    ProposalID     INT           IDENTITY(1,1),
    ProjectID      INT           NOT NULL,
    FreelancerID   INT           NOT NULL,
    BidAmount      DECIMAL(10,2) NOT NULL,
    EstimatedDays  INT           NOT NULL,
    CoverLetter    NVARCHAR(500) NOT NULL,
    SubmittedDate  DATE          NOT NULL CONSTRAINT df_Proposals_Date DEFAULT (CAST(GETDATE() AS DATE)),
    ProposalStatus VARCHAR(20)   NOT NULL CONSTRAINT df_Proposals_Status DEFAULT ('Pending'),
    CONSTRAINT pk_Proposals PRIMARY KEY (ProposalID),
    CONSTRAINT fk_Proposals_Project FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID),
    CONSTRAINT fk_Proposals_Freelancer FOREIGN KEY (FreelancerID) REFERENCES Freelancers(FreelancerID),
    CONSTRAINT uq_Proposals_ProjectFreelancer UNIQUE (ProjectID, FreelancerID),
    CONSTRAINT chk_Proposals_Bid CHECK (BidAmount > 0),
    CONSTRAINT chk_Proposals_Days CHECK (EstimatedDays > 0),
    CONSTRAINT chk_Proposals_Status CHECK (ProposalStatus IN ('Pending', 'Accepted', 'Rejected', 'Withdrawn'))
);

-- 11. Entity Table: ProjectAssignments
CREATE TABLE ProjectAssignments (
    AssignmentID      INT           IDENTITY(1,1),
    ProjectID         INT           NOT NULL,
    FreelancerID      INT           NOT NULL,
    ProposalID        INT           NOT NULL,
    AgreedAmount      DECIMAL(10,2) NOT NULL,
    AmountPaid        DECIMAL(10,2) NOT NULL CONSTRAINT df_Assign_Paid DEFAULT (0.00),
    OutstandingAmount DECIMAL(10,2) NOT NULL,
    AssignedDate      DATE          NOT NULL CONSTRAINT df_Assign_Date DEFAULT (CAST(GETDATE() AS DATE)),
    CompletionDate    DATE          NULL,
    AssignmentStatus  VARCHAR(20)   NOT NULL CONSTRAINT df_Assign_Status DEFAULT ('In Progress'),
    CONSTRAINT pk_ProjectAssignments PRIMARY KEY (AssignmentID),
    CONSTRAINT fk_Assign_Project FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID),
    CONSTRAINT fk_Assign_Freelancer FOREIGN KEY (FreelancerID) REFERENCES Freelancers(FreelancerID),
    CONSTRAINT fk_Assign_Proposal FOREIGN KEY (ProposalID) REFERENCES Proposals(ProposalID),
    CONSTRAINT uq_Assign_Project UNIQUE (ProjectID),
    CONSTRAINT uq_Assign_Proposal UNIQUE (ProposalID),
    CONSTRAINT chk_Assign_Agreed CHECK (AgreedAmount > 0),
    CONSTRAINT chk_Assign_Paid CHECK (AmountPaid >= 0),
    CONSTRAINT chk_Assign_Out CHECK (OutstandingAmount >= 0),
    CONSTRAINT chk_Assign_Status CHECK (AssignmentStatus IN ('In Progress', 'Completed', 'Disputed', 'Cancelled'))
);

-- 12. Entity Table: Payments
CREATE TABLE Payments (
    PaymentID      INT           IDENTITY(1,1),
    AssignmentID   INT           NOT NULL,
    ClientID       INT           NOT NULL,
    Amount         DECIMAL(10,2) NOT NULL,
    PaymentDate    DATE          NOT NULL CONSTRAINT df_Payments_Date DEFAULT (CAST(GETDATE() AS DATE)),
    PaymentMethod  VARCHAR(30)   NOT NULL,
    PaymentStatus  VARCHAR(20)   NOT NULL CONSTRAINT df_Payments_Status DEFAULT ('Completed'),
    TransactionRef VARCHAR(50)   NOT NULL,
    CONSTRAINT pk_Payments PRIMARY KEY (PaymentID),
    CONSTRAINT fk_Payments_Assignment FOREIGN KEY (AssignmentID) REFERENCES ProjectAssignments(AssignmentID),
    CONSTRAINT fk_Payments_Client FOREIGN KEY (ClientID) REFERENCES Clients(ClientID),
    CONSTRAINT uq_Payments_Ref UNIQUE (TransactionRef),
    CONSTRAINT chk_Payments_Amount CHECK (Amount > 0),
    CONSTRAINT chk_Payments_Method CHECK (PaymentMethod IN ('Credit Card', 'Bank Transfer', 'PayPal', 'Escrow')),
    CONSTRAINT chk_Payments_Status CHECK (PaymentStatus IN ('Pending', 'Completed', 'Failed', 'Refunded'))
);

-- 13. Entity Table: Reviews
CREATE TABLE Reviews (
    ReviewID     INT           IDENTITY(1,1),
    AssignmentID INT           NOT NULL,
    ReviewerID   INT           NOT NULL,
    RevieweeID   INT           NOT NULL,
    Rating       INT           NOT NULL,
    Comment      NVARCHAR(400) NULL,
    ReviewDate   DATE          NOT NULL CONSTRAINT df_Reviews_Date DEFAULT (CAST(GETDATE() AS DATE)),
    CONSTRAINT pk_Reviews PRIMARY KEY (ReviewID),
    CONSTRAINT fk_Reviews_Assignment FOREIGN KEY (AssignmentID) REFERENCES ProjectAssignments(AssignmentID),
    CONSTRAINT fk_Reviews_Reviewer FOREIGN KEY (ReviewerID) REFERENCES Users(UserID),
    CONSTRAINT fk_Reviews_Reviewee FOREIGN KEY (RevieweeID) REFERENCES Users(UserID),
    CONSTRAINT uq_Reviews_AssignReviewer UNIQUE (AssignmentID, ReviewerID),
    CONSTRAINT chk_Reviews_DiffUsers CHECK (ReviewerID <> RevieweeID),
    CONSTRAINT chk_Reviews_Rating CHECK (Rating BETWEEN 1 AND 5)
);
GO
