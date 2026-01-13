-- DocumentType Table (Master)
CREATE TABLE DocumentType (
    DocumentTypeID INT PRIMARY KEY IDENTITY(1,1),
    DocumentTypeName NVARCHAR(200) NOT NULL,
    DocumentTypeCode NVARCHAR(50) NOT NULL UNIQUE,
    Category NVARCHAR(100), -- Identity, Educational, Employment, Address, etc.
    Description NVARCHAR(1000),
    AllowedFileTypes NVARCHAR(200), -- PDF,JPG,PNG
    MaxFileSizeMB INT DEFAULT 5,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT
);