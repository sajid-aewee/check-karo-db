CREATE TABLE Permission (
    PermissionID INT PRIMARY KEY IDENTITY(1,1),
    PermissionName NVARCHAR(100) NOT NULL,
    PermissionCode NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(1000),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE()
);