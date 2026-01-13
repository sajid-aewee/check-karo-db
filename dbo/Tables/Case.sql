-- Case Table (Application)
CREATE TABLE [Case] (
    CaseID INT PRIMARY KEY IDENTITY(1,1),
    CaseNumber NVARCHAR(50) NOT NULL UNIQUE,
    CandidateID INT NOT NULL,
    CaseTypeID INT NOT NULL,
    CompanyID INT NULL, -- Nullable for individual cases
    AgencyID INT NOT NULL,
    CurrentStageID INT NULL, -- Current stage of the case
    CaseStatus NVARCHAR(50) DEFAULT 'Draft', -- Draft, Submitted, In Progress, Completed, Rejected, On Hold
    Priority NVARCHAR(50) DEFAULT 'Normal', -- Low, Normal, High, Urgent
    AssignedToEmployeeID INT NULL, -- Assigned employee
    AssignedDate DATETIME,
    ExpectedCompletionDate DATE,
    ActualCompletionDate DATE,
    SubmittedDate DATETIME,
    Remarks NVARCHAR(2000),
    VerificationResult NVARCHAR(50), -- Verified, Not Verified, Partially Verified, Discrepancy Found
    TotalAmount DECIMAL(18,2),
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (CandidateID) REFERENCES Candidate(CandidateID),
    FOREIGN KEY (CaseTypeID) REFERENCES CaseType(CaseTypeID),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID),
    FOREIGN KEY (AgencyID) REFERENCES Agency(AgencyID),
    FOREIGN KEY (CurrentStageID) REFERENCES CaseStage(CaseStageID),
    FOREIGN KEY (AssignedToEmployeeID) REFERENCES Employee(EmployeeID)
);

GO
CREATE INDEX IX_Case_CaseNumber ON [Case](CaseNumber)

GO
CREATE INDEX IX_Case_CandidateID ON [Case](CandidateID)

GO
CREATE INDEX IX_Case_CaseTypeID ON [Case](CaseTypeID)

GO
CREATE INDEX IX_Case_CompanyID ON [Case](CompanyID)

GO
CREATE INDEX IX_Case_AgencyID ON [Case](AgencyID)

GO
CREATE INDEX IX_Case_CaseStatus ON [Case](CaseStatus) WHERE IsActive = 1

GO
CREATE INDEX IX_Case_AssignedToEmployeeID ON [Case](AssignedToEmployeeID)