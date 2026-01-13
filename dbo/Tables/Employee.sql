-- Employee Table (Agency Employees/Associates)
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    AgencyID INT NOT NULL,
    EmployeeCode NVARCHAR(50) NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20) NOT NULL,
    Designation NVARCHAR(100),
    Department NVARCHAR(100),
    ReportingManagerID INT NULL, -- Self-referencing for hierarchy
    DateOfJoining DATE,
    DateOfBirth DATE,
    Gender NVARCHAR(20),
    Address NVARCHAR(500),
    City NVARCHAR(100),
    State NVARCHAR(100),
    Country NVARCHAR(100),
    ZipCode NVARCHAR(20),
    EmployeeType NVARCHAR(50) DEFAULT 'Full-Time', -- Full-Time, Part-Time, Contract
    Status NVARCHAR(50) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (AgencyID) REFERENCES Agency(AgencyID),
    FOREIGN KEY (ReportingManagerID) REFERENCES Employee(EmployeeID)
);