-- CaseType Table (Master Template)
CREATE TABLE CaseType (
    CaseTypeID INT PRIMARY KEY IDENTITY(1,1),
    CaseTypeCode NVARCHAR(50) NOT NULL UNIQUE,
    CaseTypeName NVARCHAR(200) NOT NULL,
    Description NVARCHAR(1000),
    Category NVARCHAR(100), -- Employment, Tenant, Matrimony, Drug Test, Criminal, etc.
    StandardTAT INT, -- Turn Around Time in days
    Priority INT DEFAULT 5, -- 1-10, lower is higher priority
    Price DECIMAL(18,2),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT
);