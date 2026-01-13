-- Candidate Table
CREATE TABLE Candidate (
    CandidateID INT PRIMARY KEY IDENTITY(1,1),
    AgencyID INT NOT NULL,
    CompanyID INT NULL, -- Nullable for individual candidates
    CandidateType NVARCHAR(50) DEFAULT 'Individual', -- Individual, Corporate
    CandidateCode NVARCHAR(50) NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    MiddleName NVARCHAR(100),
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20) NOT NULL,
    AlternatePhone NVARCHAR(20),
    DateOfBirth DATE,
    Gender NVARCHAR(20),
    Address NVARCHAR(500),
    City NVARCHAR(100),
    State NVARCHAR(100),
    Country NVARCHAR(100),
    ZipCode NVARCHAR(20),
    AadharNumber NVARCHAR(20),
    PANNumber NVARCHAR(20),
    PassportNumber NVARCHAR(20),
    Status NVARCHAR(50) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (AgencyID) REFERENCES Agency(AgencyID),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);

GO
CREATE INDEX IX_Candidate_AgencyID ON Candidate(AgencyID)

GO
CREATE INDEX IX_Candidate_CompanyID ON Candidate(CompanyID)

GO
CREATE INDEX IX_Candidate_Email ON Candidate(Email)

GO
CREATE INDEX IX_Candidate_Phone ON Candidate(Phone)

GO
CREATE INDEX IX_Candidate_CandidateCode ON Candidate(CandidateCode);