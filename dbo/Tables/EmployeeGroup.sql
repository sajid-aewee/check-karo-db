-- EmployeeGroup Table (For group assignments)
CREATE TABLE EmployeeGroup (
    EmployeeGroupID INT PRIMARY KEY IDENTITY(1,1),
    GroupName NVARCHAR(200) NOT NULL,
    GroupCode NVARCHAR(50) NOT NULL UNIQUE,
    AgencyID INT NOT NULL,
    Description NVARCHAR(1000),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (AgencyID) REFERENCES Agency(AgencyID)
);