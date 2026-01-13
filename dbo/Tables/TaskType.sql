-- TaskType Table (Master)
CREATE TABLE TaskType (
    TaskTypeID INT PRIMARY KEY IDENTITY(1,1),
    TaskTypeName NVARCHAR(200) NOT NULL,
    TaskTypeCode NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(1000),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE()
);