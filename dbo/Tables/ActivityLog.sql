-- ActivityLog Table (General activity tracking)
CREATE TABLE ActivityLog (
    ActivityLogID BIGINT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    UserType NVARCHAR(50) NOT NULL,
    ActivityType NVARCHAR(100) NOT NULL, -- Document Upload, Case Created, etc.
    ActivityDescription NVARCHAR(1000),
    ReferenceTable NVARCHAR(100),
    ReferenceID INT,
    IPAddress NVARCHAR(50),
    CreatedDate DATETIME DEFAULT GETDATE()
);