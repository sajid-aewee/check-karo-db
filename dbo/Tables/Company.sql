-- Company Table
CREATE TABLE Company (
    CompanyID INT PRIMARY KEY IDENTITY(1,1),
    AgencyID INT NOT NULL,
    CompanyName NVARCHAR(200) NOT NULL,
    CompanyCode NVARCHAR(50) NOT NULL,
    Industry NVARCHAR(100),
    ContactPersonName NVARCHAR(200),
    ContactEmail NVARCHAR(100) NOT NULL,
    ContactPhone NVARCHAR(20) NOT NULL,
    Address NVARCHAR(500),
    City NVARCHAR(100),
    State NVARCHAR(100),
    Country NVARCHAR(100),
    ZipCode NVARCHAR(20),
    GSTNumber NVARCHAR(50),
    PANNumber NVARCHAR(20),
    LicenseAllotted INT DEFAULT 0,
    LicenseUsed INT DEFAULT 0,
    LicenseExpiryDate DATE,
    Status NVARCHAR(50) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (AgencyID) REFERENCES Agency(AgencyID)
);

GO
CREATE INDEX IX_Company_AgencyID ON Company(AgencyID)

GO
CREATE INDEX IX_Company_CompanyCode ON Company(CompanyCode)

GO
CREATE INDEX IX_Company_Status ON Company(Status) WHERE IsActive = 1