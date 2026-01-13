-- Role Table (Master)
CREATE TABLE Role (
    RoleID INT PRIMARY KEY IDENTITY(1,1),
    RoleName NVARCHAR(100) NOT NULL,
    RoleCode NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(1000),
    RoleType NVARCHAR(50) NOT NULL, -- Agency, Company, Employee, Candidate
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT
);