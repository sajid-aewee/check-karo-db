CREATE TABLE Agency (
    AgencyID INT PRIMARY KEY IDENTITY(1,1),
    AgencyName VARCHAR(200) NOT NULL,
    AgencyCode VARCHAR(50) NOT NULL UNIQUE,
    ContactEmail VARCHAR(100) NOT NULL,
    ContactPhone VARCHAR(20) NOT NULL,
    Address VARCHAR(500),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    ZipCode VARCHAR(20),
    LicenseNumber VARCHAR(100),
    LicenseExpiryDate DATE,
    GSTNumber VARCHAR(50),
    PANNumber VARCHAR(20),
    Status VARCHAR(50) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    IsActive BIT DEFAULT 1
)

GO

CREATE INDEX IX_Agency_AgencyCode ON Agency(AgencyCode)

